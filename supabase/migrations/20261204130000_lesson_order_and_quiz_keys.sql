-- Lessons open in order, and quiz answers stay on the server.
--
-- 1. Quiz answers and explanations move from tasks.data to quiz_keys, which only
--    admins can read. check_quiz grades answers, saves the score and only then
--    returns the key. Students can no longer write quiz scores themselves.
-- 2. A lesson opens once the student has completed the previous one. A lesson with
--    tasks completes itself when every task has been tried, whatever the score:
--    a quiz checked, flashcards finished, writing or a recording sent.
--    Existing progress is kept, and lessons whose tasks were all tried already
--    are marked complete below.
begin;

-- ---------- quiz answers ----------
create table public.quiz_keys (
  task_id uuid primary key references public.tasks(id) on delete cascade deferrable initially deferred,
  keys jsonb not null default '[]'::jsonb
);
alter table public.quiz_keys enable row level security;
create policy "quiz keys: admin only" on public.quiz_keys
  for all using (public.is_admin()) with check (public.is_admin());

-- Whenever a quiz is saved with answers in it, keep the answers in quiz_keys and
-- strip them from tasks.data. A save without answers leaves the stored key alone.
create function public.split_quiz_key() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  questions jsonb := coalesce(new.data->'questions', '[]'::jsonb);
begin
  if new.kind <> 'quiz' or jsonb_typeof(questions) <> 'array'
     or not exists (select 1 from jsonb_array_elements(questions) q where q ? 'correct') then
    return new;
  end if;
  insert into public.quiz_keys (task_id, keys)
  select new.id, coalesce(jsonb_agg(jsonb_strip_nulls(jsonb_build_object(
           'correct', q->'correct',
           'explanation', q->'explanation',
           'explanation_kk', q->'explanation_kk',
           'explanation_en', q->'explanation_en')) order by n), '[]'::jsonb)
  from jsonb_array_elements(questions) with ordinality as e(q, n)
  on conflict (task_id) do update set keys = excluded.keys;
  new.data := jsonb_set(new.data, '{questions}', (
    select coalesce(jsonb_agg(q - 'correct' - 'explanation' - 'explanation_kk' - 'explanation_en' order by n), '[]'::jsonb)
    from jsonb_array_elements(questions) with ordinality as e(q, n)));
  return new;
end;
$$;
create trigger tasks_split_quiz_key before insert or update on public.tasks
for each row execute procedure public.split_quiz_key();

-- Move the answers of every existing quiz.
update public.tasks set data = data where kind = 'quiz';

-- ---------- lesson order ----------
-- Same rule as lessonLock in src/lib/unlock.ts: the first published lesson is open;
-- any other opens once the student has completed a published lesson at the previous
-- position or later (so a lesson added in the middle never locks one already reached).
create or replace function public.can_open_lesson(target_lesson uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select public.is_admin() or exists (
    select 1 from public.lessons l join public.courses c on c.id = l.course_id
    where l.id = target_lesson and l.is_published and c.is_published
      and (l.is_free or public.has_access(auth.uid()))
      and (
        not exists (
          select 1 from public.lessons p
          where p.course_id = l.course_id and p.is_published and p.sort < l.sort
        )
        or exists (
          select 1 from public.lesson_progress lp join public.lessons d on d.id = lp.lesson_id
          where lp.student_id = auth.uid() and d.course_id = l.course_id and d.is_published
            and d.sort >= (
              select max(p.sort) from public.lessons p
              where p.course_id = l.course_id and p.is_published and p.sort < l.sort
            )
        )
      )
  );
$$;

-- Marks a lesson complete once every one of its tasks has been tried.
create function public.refresh_lesson_completion(p_student uuid, p_lesson uuid) returns void
language plpgsql security definer set search_path = public as $$
begin
  if p_student is null or p_lesson is null then return; end if;
  if exists (select 1 from public.tasks t where t.lesson_id = p_lesson)
     and not exists (
       select 1 from public.tasks t
       where t.lesson_id = p_lesson and not (
         case when t.kind in ('quiz', 'vocabulary')
           then exists (select 1 from public.task_results r where r.student_id = p_student and r.task_id = t.id)
           else exists (select 1 from public.submissions s where s.student_id = p_student and s.task_id = t.id)
         end)
     )
  then
    insert into public.lesson_progress (student_id, lesson_id) values (p_student, p_lesson)
    on conflict do nothing;
  end if;
end;
$$;
revoke all on function public.refresh_lesson_completion(uuid, uuid) from public, anon, authenticated;

create function public.complete_lesson_after_result() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  perform public.refresh_lesson_completion(new.student_id, (select t.lesson_id from public.tasks t where t.id = new.task_id));
  return null;
end;
$$;
create trigger task_results_complete_lesson after insert or update on public.task_results
for each row execute procedure public.complete_lesson_after_result();

create function public.complete_lesson_after_submission() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  perform public.refresh_lesson_completion(new.student_id, new.lesson_id);
  return null;
end;
$$;
create trigger submissions_complete_lesson after insert or update on public.submissions
for each row execute procedure public.complete_lesson_after_submission();

-- ---------- grading ----------
create function public.check_quiz(quiz uuid, choices int[]) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  target public.tasks;
  answer_key jsonb;
  v_total int;
  v_score int := 0;
begin
  select * into target from public.tasks where id = quiz and kind = 'quiz';
  if not found or not public.can_open_lesson(target.lesson_id) then
    raise exception 'Quiz not available';
  end if;
  select k.keys into answer_key from public.quiz_keys k where k.task_id = quiz;
  v_total := coalesce(jsonb_array_length(answer_key), 0);
  if v_total = 0 then raise exception 'Quiz has no answers yet'; end if;
  if coalesce(cardinality(choices), 0) <> v_total then raise exception 'Answer every question'; end if;
  for i in 1..v_total loop
    if choices[i] = (answer_key->(i - 1)->>'correct')::int then v_score := v_score + 1; end if;
  end loop;
  -- Visitors trying the free lesson get feedback; only signed-in students keep a score.
  if auth.uid() is not null then
    insert into public.task_results (student_id, task_id, score, total)
    values (auth.uid(), quiz, v_score, v_total)
    on conflict (student_id, task_id) do update
      set score = greatest(public.task_results.score, excluded.score),
          total = excluded.total,
          updated_at = now();
  end if;
  return jsonb_build_object('score', v_score, 'total', v_total, 'key', answer_key);
end;
$$;
revoke all on function public.check_quiz(uuid, int[]) from public;
grant execute on function public.check_quiz(uuid, int[]) to anon, authenticated;

-- ---------- what students may write ----------
-- Quiz scores come only from check_quiz; students save flashcard results themselves.
drop policy "results: own" on public.task_results;
create policy "results: own reads" on public.task_results
  for select using (student_id = auth.uid());
create policy "results: own flashcards" on public.task_results
  for insert with check (
    student_id = auth.uid() and exists (
      select 1 from public.tasks t
      where t.id = task_results.task_id and t.kind = 'vocabulary' and public.can_open_lesson(t.lesson_id)
    )
  );
create policy "results: own flashcards update" on public.task_results
  for update using (
    student_id = auth.uid() and exists (
      select 1 from public.tasks t where t.id = task_results.task_id and t.kind = 'vocabulary'
    )
  ) with check (student_id = auth.uid());

-- Students mark only lessons without tasks as done; the rest complete themselves.
drop policy "progress: own" on public.lesson_progress;
create policy "progress: own reads" on public.lesson_progress
  for select using (student_id = auth.uid());
create policy "progress: own lessons without tasks" on public.lesson_progress
  for insert with check (
    student_id = auth.uid()
    and public.can_open_lesson(lesson_progress.lesson_id)
    and not exists (select 1 from public.tasks t where t.lesson_id = lesson_progress.lesson_id)
  );

-- ---------- existing students ----------
do $$
declare
  pair record;
begin
  for pair in
    select r.student_id, t.lesson_id from public.task_results r join public.tasks t on t.id = r.task_id
    union
    select s.student_id, s.lesson_id from public.submissions s
  loop
    perform public.refresh_lesson_completion(pair.student_id, pair.lesson_id);
  end loop;
end;
$$;

commit;
