-- Step 1. Run once in a new project.
begin;
-- ===== 202611010001_school_platform.sql =====
-- English City: online school with a catalog subscription, Kaspi QR payments
-- checked by an admin, YouTube lessons and tasks reviewed by the admin.
-- Safe to run on a fresh project and on one that ran the old demo schema.

-- ---------- legacy demo schema ----------
drop view if exists public.teacher_student_progress;
drop table if exists public.class_members cascade;
drop table if exists public.classes cascade;
drop table if exists public.submissions cascade;
drop table if exists public.lesson_progress cascade;
drop table if exists public.profiles cascade;
drop function if exists public.is_teacher_of(uuid) cascade;
drop function if exists public.handle_new_user() cascade;
drop type if exists public.submission_kind cascade;
drop type if exists public.submission_status cascade;
drop type if exists public.user_role cascade;
drop policy if exists "audio: student uploads own folder" on storage.objects;
drop policy if exists "audio: student or teacher reads" on storage.objects;

-- ---------- types ----------
create type public.app_role as enum ('student', 'admin');
create type public.task_kind as enum ('pronunciation', 'quiz', 'writing', 'vocabulary');
create type public.payment_status as enum ('pending', 'approved', 'rejected');
create type public.review_status as enum ('submitted', 'reviewed', 'needs_work');

-- ---------- people ----------
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  phone text not null default '',
  email text not null default '',
  role public.app_role not null default 'student',
  created_at timestamptz not null default now()
);

create function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'admin');
$$;

-- ---------- subscription ----------
create table public.plans (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  title_kk text not null default '',
  description text not null default '',
  description_kk text not null default '',
  days int not null check (days > 0),
  price int not null check (price >= 0),
  old_price int check (old_price is null or old_price >= 0),
  featured boolean not null default false,
  is_active boolean not null default true,
  sort int not null default 0,
  created_at timestamptz not null default now()
);

create table public.payment_settings (
  id int primary key default 1 check (id = 1),
  qr_url text not null default '',
  recipient text not null default '',
  instructions text not null default '',
  instructions_kk text not null default '',
  updated_at timestamptz not null default now()
);
insert into public.payment_settings (id) values (1);

create table public.payment_requests (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.profiles(id) on delete cascade,
  plan_id uuid references public.plans(id) on delete set null,
  plan_title text not null default '',
  amount int not null default 0,
  days int not null default 0,
  payer_name text not null,
  payer_phone text not null,
  status public.payment_status not null default 'pending',
  admin_note text not null default '',
  reviewed_by uuid references public.profiles(id),
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);
create index payment_requests_status_idx on public.payment_requests (status, created_at desc);

create table public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.profiles(id) on delete cascade,
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  payment_id uuid references public.payment_requests(id) on delete set null,
  note text not null default '',
  granted_by uuid references public.profiles(id),
  created_at timestamptz not null default now()
);
create index subscriptions_student_idx on public.subscriptions (student_id, ends_at desc);

create function public.has_access(target uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.subscriptions
    where student_id = target and starts_at <= now() and ends_at > now()
  );
$$;

-- ---------- content ----------
create table public.courses (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9-]+$'),
  title text not null,
  title_kk text not null default '',
  subtitle text not null default '',
  subtitle_kk text not null default '',
  description text not null default '',
  description_kk text not null default '',
  level text not null check (level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  category text not null default 'general' check (category in ('general', 'speaking', 'grammar', 'ielts', 'business')),
  glyph text not null default '',
  cover_url text not null default '',
  is_published boolean not null default false,
  sort int not null default 0,
  created_at timestamptz not null default now()
);

-- Lesson outline: readable by everyone so the catalog can show the programme.
create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.courses(id) on delete cascade,
  sort int not null default 0,
  title text not null,
  title_kk text not null default '',
  summary text not null default '',
  summary_kk text not null default '',
  minutes int not null default 10,
  is_free boolean not null default false,
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);
create index lessons_course_idx on public.lessons (course_id, sort);

-- Lesson materials and tasks: only for subscribers, free lessons and the admin.
create table public.lesson_materials (
  lesson_id uuid primary key references public.lessons(id) on delete cascade,
  video_url text not null default '',
  body text not null default '',
  body_kk text not null default ''
);

create table public.tasks (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  sort int not null default 0,
  kind public.task_kind not null,
  title text not null default '',
  prompt text not null default '',
  prompt_kk text not null default '',
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index tasks_lesson_idx on public.tasks (lesson_id, sort);

create function public.can_open_lesson(target_lesson uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select public.is_admin() or exists (
    select 1 from public.lessons l join public.courses c on c.id = l.course_id
    where l.id = target_lesson and l.is_published and c.is_published
      and (l.is_free or public.has_access(auth.uid()))
  );
$$;

-- ---------- learning ----------
create table public.lesson_progress (
  student_id uuid references public.profiles(id) on delete cascade,
  lesson_id uuid references public.lessons(id) on delete cascade,
  completed_at timestamptz not null default now(),
  primary key (student_id, lesson_id)
);

-- Auto-checked tasks (quiz, vocabulary): best result per student.
create table public.task_results (
  student_id uuid references public.profiles(id) on delete cascade,
  task_id uuid references public.tasks(id) on delete cascade,
  score int not null,
  total int not null,
  updated_at timestamptz not null default now(),
  primary key (student_id, task_id)
);

-- Tasks the admin reviews (pronunciation, writing). One per student and task;
-- resubmitting resets the status to "submitted".
create table public.submissions (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.profiles(id) on delete cascade,
  task_id uuid not null references public.tasks(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  kind public.task_kind not null,
  answer jsonb not null default '{}'::jsonb,
  auto_score int,
  status public.review_status not null default 'submitted',
  score int check (score is null or score between 0 and 100),
  feedback text not null default '',
  feedback_audio_path text not null default '',
  reviewed_by uuid references public.profiles(id),
  reviewed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (student_id, task_id)
);
create index submissions_status_idx on public.submissions (status, updated_at desc);

-- ---------- triggers ----------
create function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, phone, email)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'name', ''),
    coalesce(new.raw_user_meta_data->>'phone', ''),
    coalesce(new.email, '')
  );
  return new;
end;
$$;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

-- Students may edit their name and phone, never their role or email.
-- (auth.uid() is null in the SQL editor, where the first admin is promoted.)
create function public.guard_profile() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is not null and not public.is_admin() then
    new.role := old.role;
    new.email := old.email;
  end if;
  return new;
end;
$$;
create trigger profiles_guard before update on public.profiles
for each row execute procedure public.guard_profile();

-- The price and term are copied from the plan, so a request can't be forged.
create function public.fill_payment_request() returns trigger
language plpgsql security definer set search_path = public as $$
declare p public.plans;
begin
  select * into p from public.plans where id = new.plan_id and is_active;
  if not found then raise exception 'Plan is not available'; end if;
  new.plan_title := p.title;
  new.amount := p.price;
  new.days := p.days;
  new.status := 'pending';
  new.admin_note := '';
  new.reviewed_by := null;
  new.reviewed_at := null;
  return new;
end;
$$;
create trigger payment_requests_fill before insert on public.payment_requests
for each row execute procedure public.fill_payment_request();

-- A student's resubmission goes back to the review queue.
create function public.guard_submission() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then
    if tg_op = 'UPDATE' then
      new.created_at := old.created_at;
    end if;
    new.status := 'submitted';
    new.score := null;
    new.feedback := '';
    new.feedback_audio_path := '';
    new.reviewed_by := null;
    new.reviewed_at := null;
  end if;
  new.updated_at := now();
  return new;
end;
$$;
create trigger submissions_guard before insert or update on public.submissions
for each row execute procedure public.guard_submission();

-- ---------- admin actions ----------
create function public.grant_access(target uuid, extra_days int, reason text default '', payment uuid default null)
returns timestamptz
language plpgsql security definer set search_path = public as $$
declare start_at timestamptz; end_at timestamptz;
begin
  if not public.is_admin() then raise exception 'Only admins can grant access'; end if;
  if extra_days <= 0 then raise exception 'Days must be positive'; end if;
  select greatest(now(), coalesce(max(ends_at), now())) into start_at
  from public.subscriptions where student_id = target;
  end_at := start_at + make_interval(days => extra_days);
  insert into public.subscriptions (student_id, starts_at, ends_at, payment_id, note, granted_by)
  values (target, start_at, end_at, payment, coalesce(reason, ''), auth.uid());
  return end_at;
end;
$$;

create function public.approve_payment(request uuid) returns timestamptz
language plpgsql security definer set search_path = public as $$
declare r public.payment_requests; end_at timestamptz;
begin
  if not public.is_admin() then raise exception 'Only admins can approve payments'; end if;
  select * into r from public.payment_requests where id = request for update;
  if not found or r.status <> 'pending' then raise exception 'Request is not pending'; end if;
  end_at := public.grant_access(r.student_id, r.days, r.plan_title, r.id);
  update public.payment_requests
  set status = 'approved', reviewed_by = auth.uid(), reviewed_at = now()
  where id = request;
  return end_at;
end;
$$;

create function public.reject_payment(request uuid, note text) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Only admins can reject payments'; end if;
  update public.payment_requests
  set status = 'rejected', admin_note = coalesce(note, ''), reviewed_by = auth.uid(), reviewed_at = now()
  where id = request and status = 'pending';
  if not found then raise exception 'Request is not pending'; end if;
end;
$$;

create function public.revoke_access(target uuid) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Only admins can revoke access'; end if;
  update public.subscriptions set ends_at = now()
  where student_id = target and ends_at > now();
end;
$$;

-- ---------- row level security ----------
alter table public.profiles enable row level security;
alter table public.plans enable row level security;
alter table public.payment_settings enable row level security;
alter table public.payment_requests enable row level security;
alter table public.subscriptions enable row level security;
alter table public.courses enable row level security;
alter table public.lessons enable row level security;
alter table public.lesson_materials enable row level security;
alter table public.tasks enable row level security;
alter table public.lesson_progress enable row level security;
alter table public.task_results enable row level security;
alter table public.submissions enable row level security;

create policy "profiles: own or admin reads" on public.profiles for select using (id = auth.uid() or public.is_admin());
create policy "profiles: own or admin updates" on public.profiles for update using (id = auth.uid() or public.is_admin());

create policy "plans: active are public" on public.plans for select using (is_active or public.is_admin());
create policy "plans: admin writes" on public.plans for all using (public.is_admin()) with check (public.is_admin());

create policy "payment settings: public" on public.payment_settings for select using (true);
create policy "payment settings: admin writes" on public.payment_settings for update using (public.is_admin());

create policy "payments: own or admin reads" on public.payment_requests for select using (student_id = auth.uid() or public.is_admin());
create policy "payments: student creates own" on public.payment_requests for insert with check (student_id = auth.uid());

create policy "subscriptions: own or admin reads" on public.subscriptions for select using (student_id = auth.uid() or public.is_admin());

create policy "courses: published are public" on public.courses for select using (is_published or public.is_admin());
create policy "courses: admin writes" on public.courses for all using (public.is_admin()) with check (public.is_admin());

create policy "lessons: outline is public" on public.lessons for select using (
  public.is_admin() or (is_published and exists (select 1 from public.courses c where c.id = course_id and c.is_published))
);
create policy "lessons: admin writes" on public.lessons for all using (public.is_admin()) with check (public.is_admin());

create policy "materials: open lessons" on public.lesson_materials for select using (public.can_open_lesson(lesson_id));
create policy "materials: admin writes" on public.lesson_materials for all using (public.is_admin()) with check (public.is_admin());

create policy "tasks: open lessons" on public.tasks for select using (public.can_open_lesson(lesson_id));
create policy "tasks: admin writes" on public.tasks for all using (public.is_admin()) with check (public.is_admin());

create policy "progress: own" on public.lesson_progress for all using (student_id = auth.uid()) with check (student_id = auth.uid() and public.can_open_lesson(lesson_id));
create policy "progress: admin reads" on public.lesson_progress for select using (public.is_admin());

create policy "results: own" on public.task_results for all using (student_id = auth.uid()) with check (student_id = auth.uid());
create policy "results: admin reads" on public.task_results for select using (public.is_admin());

create policy "submissions: own reads" on public.submissions for select using (student_id = auth.uid() or public.is_admin());
create policy "submissions: own creates" on public.submissions for insert with check (
  student_id = auth.uid() and exists (select 1 from public.tasks t where t.id = task_id and public.can_open_lesson(t.lesson_id))
);
create policy "submissions: own or admin updates" on public.submissions for update using (student_id = auth.uid() or public.is_admin());

-- ---------- storage ----------
-- Voice recordings: <student id>/<file>. The admin's voice replies go in the
-- student's folder too, so the student can play them back.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('student-audio', 'student-audio', false, 10485760, array['audio/webm', 'audio/ogg', 'audio/mpeg', 'audio/mp4', 'audio/wav'])
on conflict (id) do update set allowed_mime_types = excluded.allowed_mime_types, file_size_limit = excluded.file_size_limit;

-- Kaspi QR and course covers.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('public-assets', 'public-assets', true, 5242880, array['image/png', 'image/jpeg', 'image/webp', 'image/svg+xml'])
on conflict (id) do nothing;

create policy "audio: student uploads own folder" on storage.objects for insert to authenticated
with check (bucket_id = 'student-audio' and ((storage.foldername(name))[1] = auth.uid()::text or public.is_admin()));
create policy "audio: owner or admin reads" on storage.objects for select to authenticated
using (bucket_id = 'student-audio' and ((storage.foldername(name))[1] = auth.uid()::text or public.is_admin()));
create policy "assets: admin uploads" on storage.objects for insert to authenticated
with check (bucket_id = 'public-assets' and public.is_admin());
create policy "assets: admin updates" on storage.objects for update to authenticated
using (bucket_id = 'public-assets' and public.is_admin());

-- ===== 202611020001_plan_prices.sql =====
-- New pricing: 7 000 ₸ per month; longer plans keep their discount against that base.
update public.plans set price = 7000,  old_price = null  where id = '00000000-0000-4000-8000-000000000001';
update public.plans set price = 17900, old_price = 21000 where id = '00000000-0000-4000-8000-000000000002';
update public.plans set price = 56900, old_price = 84000 where id = '00000000-0000-4000-8000-000000000003';

-- ===== 202611020002_english_content.sql =====
-- English versions of student-facing content, plus Kazakh task titles.
-- Empty means "show the Russian text".
alter table public.plans
  add column if not exists title_en text not null default '',
  add column if not exists description_en text not null default '';

alter table public.payment_settings
  add column if not exists instructions_en text not null default '';

alter table public.courses
  add column if not exists title_en text not null default '',
  add column if not exists subtitle_en text not null default '',
  add column if not exists description_en text not null default '';

alter table public.lessons
  add column if not exists title_en text not null default '',
  add column if not exists summary_en text not null default '';

alter table public.lesson_materials
  add column if not exists body_en text not null default '';

alter table public.tasks
  add column if not exists title_kk text not null default '',
  add column if not exists title_en text not null default '',
  add column if not exists prompt_en text not null default '';

-- Translations for the starter content, only where still empty (admin edits are kept).
update public.plans set title_en = '1 month' where id = '00000000-0000-4000-8000-000000000001' and title_en = '';
update public.plans set description_en = 'Try the format and complete your first course.' where id = '00000000-0000-4000-8000-000000000001' and description_en = '';
update public.plans set title_en = '3 months' where id = '00000000-0000-4000-8000-000000000002' and title_en = '';
update public.plans set description_en = 'The best option to move up one level.' where id = '00000000-0000-4000-8000-000000000002' and description_en = '';
update public.plans set title_en = '12 months' where id = '00000000-0000-4000-8000-000000000003' and title_en = '';
update public.plans set description_en = 'The whole path from A1 to B2 at your own pace.' where id = '00000000-0000-4000-8000-000000000003' and description_en = '';
update public.payment_settings set instructions_en = 'Open the Kaspi.kz app, tap “Kaspi QR” and scan the code. Check the amount and confirm the payment. After paying, come back to this page and enter the payer''s name and the phone number you paid from.' where id = 1 and instructions_en = '';
update public.courses set title_en = 'First Steps' where id = '00000000-0000-4000-8000-000000000200' and title_en = '';
update public.courses set subtitle_en = 'English from scratch: introductions, numbers, first phrases' where id = '00000000-0000-4000-8000-000000000200' and subtitle_en = '';
update public.courses set description_en = 'A course for complete beginners. Learn to say hello, talk about yourself and understand simple questions. You can listen to every word and repeat after the speaker.' where id = '00000000-0000-4000-8000-000000000200' and description_en = '';
update public.lessons set summary_en = 'Greetings and introducing yourself in three phrases.' where id = '00000000-0000-4000-8000-000000000201' and summary_en = '';
update public.lessons set title_en = 'Hello! Let''s meet' where id = '00000000-0000-4000-8000-000000000201' and title_en = '';
update public.lesson_materials set body_en = '## How to introduce yourself
In English, an introduction is built from three short phrases:
- **Hello! My name is Aruzhan.**
- **I''m from Almaty.**
- **Nice to meet you!**

Listen to each phrase, repeat it out loud and record yourself in the task below.' where lesson_id = '00000000-0000-4000-8000-000000000201' and body_en = '';
update public.tasks set title_kk = 'Танысу сөздері' where id = '00000000-0000-4000-8000-000000020101' and title_kk = '';
update public.tasks set title_en = 'Words for introductions' where id = '00000000-0000-4000-8000-000000020101' and title_en = '';
update public.tasks set prompt_en = 'Flip the card, listen to the word and mark whether you know it.' where id = '00000000-0000-4000-8000-000000020101' and prompt_en = '';
update public.tasks set title_kk = 'Өзіңіз туралы айтыңыз' where id = '00000000-0000-4000-8000-000000020102' and title_kk = '';
update public.tasks set title_en = 'Talk about yourself' where id = '00000000-0000-4000-8000-000000020102' and title_en = '';
update public.tasks set prompt_en = 'Listen to the phrase, record yourself and see which words were recognised.' where id = '00000000-0000-4000-8000-000000020102' and prompt_en = '';
update public.tasks set title_kk = 'Өзіңізді тексеріңіз' where id = '00000000-0000-4000-8000-000000020103' and title_kk = '';
update public.tasks set title_en = 'Check yourself' where id = '00000000-0000-4000-8000-000000020103' and title_en = '';
update public.tasks set prompt_en = 'Choose the correct option.' where id = '00000000-0000-4000-8000-000000020103' and prompt_en = '';
update public.lessons set summary_en = 'Numbers from 0 to 20 and how to say a phone number.' where id = '00000000-0000-4000-8000-000000000202' and summary_en = '';
update public.lessons set title_en = 'Numbers & phone numbers' where id = '00000000-0000-4000-8000-000000000202' and title_en = '';
update public.lesson_materials set body_en = '## Phone numbers in English
Say the digits one by one: **seven, seven, zero, one…** Zero is often read as **oh**. Two identical digits in a row can be said with **double**: 77 — **double seven**.' where lesson_id = '00000000-0000-4000-8000-000000000202' and body_en = '';
update public.tasks set title_kk = 'Сандар' where id = '00000000-0000-4000-8000-000000020201' and title_kk = '';
update public.tasks set title_en = 'Numbers' where id = '00000000-0000-4000-8000-000000020201' and title_en = '';
update public.tasks set prompt_en = 'Repeat the numbers out loud with the speaker.' where id = '00000000-0000-4000-8000-000000020201' and prompt_en = '';
update public.tasks set title_kk = 'Нөміріңізді айтыңыз' where id = '00000000-0000-4000-8000-000000020202' and title_kk = '';
update public.tasks set title_en = 'Say your number' where id = '00000000-0000-4000-8000-000000020202' and title_en = '';
update public.tasks set prompt_en = 'Say the number the way native speakers do.' where id = '00000000-0000-4000-8000-000000020202' and prompt_en = '';
update public.courses set title_en = 'Clear Pronunciation' where id = '00000000-0000-4000-8000-000000000300' and title_en = '';
update public.courses set subtitle_en = 'Sounds that don''t exist in Russian or Kazakh' where id = '00000000-0000-4000-8000-000000000300' and subtitle_en = '';
update public.courses set description_en = 'A pronunciation trainer: listen to the model, record yourself, instantly see which words were unclear, and get voice feedback from a teacher.' where id = '00000000-0000-4000-8000-000000000300' and description_en = '';
update public.lessons set summary_en = 'The dental sounds /θ/ and /ð/: think, this, three.' where id = '00000000-0000-4000-8000-000000000301' and summary_en = '';
update public.lessons set title_en = 'The TH sound' where id = '00000000-0000-4000-8000-000000000301' and title_en = '';
update public.lesson_materials set body_en = '## How to make the TH sound
The tip of your tongue peeks out slightly between your teeth, and air flows over it.
- **/θ/** — voiceless: think, three, thank you
- **/ð/** — voiced: this, that, mother

Don''t replace TH with “s”, “z” or “f” — the word can turn into a different one: **think → sink**.' where lesson_id = '00000000-0000-4000-8000-000000000301' and body_en = '';
update public.tasks set title_kk = 'TH дыбысы бар жаңылтпаштар' where id = '00000000-0000-4000-8000-000000030101' and title_kk = '';
update public.tasks set title_en = 'TH tongue twisters' where id = '00000000-0000-4000-8000-000000030101' and title_en = '';
update public.tasks set prompt_en = 'Listen at slow speed first, then record yourself.' where id = '00000000-0000-4000-8000-000000030101' and prompt_en = '';
update public.lessons set summary_en = 'Where to put the stress in long words.' where id = '00000000-0000-4000-8000-000000000302' and summary_en = '';
update public.lessons set title_en = 'Word stress' where id = '00000000-0000-4000-8000-000000000302' and title_en = '';
update public.lesson_materials set body_en = '## Stress changes meaning
In English, the stressed syllable is longer and louder, while unstressed ones sound short and unclear.
- **PREsent** — a gift, **preSENT** — to show or introduce
- **PHOtograph**, **phoTOgrapher**, **photoGRAPHic** — the stress “moves” along with the suffix.' where lesson_id = '00000000-0000-4000-8000-000000000302' and body_en = '';
update public.tasks set title_kk = 'Сөздердегі екпін' where id = '00000000-0000-4000-8000-000000030201' and title_kk = '';
update public.tasks set title_en = 'Stress in words' where id = '00000000-0000-4000-8000-000000030201' and title_en = '';
update public.tasks set prompt_en = 'Stress the key syllable with your voice.' where id = '00000000-0000-4000-8000-000000030201' and prompt_en = '';
update public.tasks set title_kk = 'Екпін қайда?' where id = '00000000-0000-4000-8000-000000030202' and title_kk = '';
update public.tasks set title_en = 'Where''s the stress?' where id = '00000000-0000-4000-8000-000000030202' and title_en = '';
update public.tasks set prompt_en = 'Choose the option with the correct stress.' where id = '00000000-0000-4000-8000-000000030202' and prompt_en = '';
update public.courses set title_en = 'Everyday English' where id = '00000000-0000-4000-8000-000000000100' and title_en = '';
update public.courses set subtitle_en = 'Stories, changes and confident speaking in the past tense' where id = '00000000-0000-4000-8000-000000000100' and subtitle_en = '';
update public.courses set description_en = 'A unit about new beginnings: vocabulary for talking about change, past simple and past continuous, reading, listening to a TED talk, and telling your own story out loud and in writing. A teacher checks the speaking and writing tasks.' where id = '00000000-0000-4000-8000-000000000100' and description_en = '';
update public.lessons set summary_en = 'When did you last try something new?' where id = '00000000-0000-4000-8000-000000000101' and summary_en = '';
update public.lessons set title_en = 'Start here' where id = '00000000-0000-4000-8000-000000000101' and title_en = '';
update public.lesson_materials set body_en = '## When did you last try something new?
In this unit you''ll talk about changes in life, understand other people''s stories and tell your own.

Watch a short talk: the speaker tried something new for 30 days in a row. Try to catch the main idea — we''ll look at the details later.' where lesson_id = '00000000-0000-4000-8000-000000000101' and body_en = '';
update public.tasks set title_kk = 'Дайындық' where id = '00000000-0000-4000-8000-000000010101' and title_kk = '';
update public.tasks set title_en = 'Warm-up' where id = '00000000-0000-4000-8000-000000010101' and title_en = '';
update public.tasks set prompt_en = 'Think of one thing you started recently. What made you begin? Write 2–3 sentences.' where id = '00000000-0000-4000-8000-000000010101' and prompt_en = '';
update public.lessons set summary_en = 'Phrases for talking about change.' where id = '00000000-0000-4000-8000-000000000102' and summary_en = '';
update public.lessons set title_en = 'People & routines' where id = '00000000-0000-4000-8000-000000000102' and title_en = '';
update public.lesson_materials set body_en = '## Build your word power
These phrases will help you talk about new experiences. Learn them as ready-made chunks — not word by word.' where lesson_id = '00000000-0000-4000-8000-000000000102' and body_en = '';
update public.tasks set title_kk = 'Бөлім тіркестері' where id = '00000000-0000-4000-8000-000000010201' and title_kk = '';
update public.tasks set title_en = 'Unit phrases' where id = '00000000-0000-4000-8000-000000010201' and title_en = '';
update public.tasks set prompt_en = 'Flip the card and repeat the phrase out loud.' where id = '00000000-0000-4000-8000-000000010201' and prompt_en = '';
update public.tasks set title_kk = 'Сөйлеудегі тіркестер' where id = '00000000-0000-4000-8000-000000010202' and title_kk = '';
update public.tasks set title_en = 'Phrases in speech' where id = '00000000-0000-4000-8000-000000010202' and title_en = '';
update public.tasks set prompt_en = 'Say each phrase as a whole, with a natural rhythm.' where id = '00000000-0000-4000-8000-000000010202' and prompt_en = '';
update public.lessons set summary_en = 'Past simple and past continuous in one story.' where id = '00000000-0000-4000-8000-000000000103' and summary_en = '';
update public.lessons set title_en = 'Stories in progress' where id = '00000000-0000-4000-8000-000000000103' and title_en = '';
update public.lesson_materials set body_en = '## Past simple + past continuous
- **Past continuous** — a background action that was in progress: **I was waiting for a bus.**
- **Past simple** — the event that interrupted it: **I saw a poster.**

Together: **While I was waiting for a bus, I saw a poster.**

## The -ed ending
In regular verbs, -ed is pronounced in three ways: **/t/** (noticed), **/d/** (learned), **/ɪd/** (started — after t and d).' where lesson_id = '00000000-0000-4000-8000-000000000103' and body_en = '';
update public.tasks set title_kk = '-ed жалғауы' where id = '00000000-0000-4000-8000-000000010301' and title_kk = '';
update public.tasks set title_en = 'The -ed ending' where id = '00000000-0000-4000-8000-000000010301' and title_en = '';
update public.tasks set prompt_en = 'Pay attention to the last sound of the verb.' where id = '00000000-0000-4000-8000-000000010301' and prompt_en = '';
update public.tasks set title_kk = 'Grammar practice' where id = '00000000-0000-4000-8000-000000010302' and title_kk = '';
update public.tasks set title_en = 'Grammar practice' where id = '00000000-0000-4000-8000-000000010302' and title_en = '';
update public.tasks set prompt_en = 'Choose the correct form.' where id = '00000000-0000-4000-8000-000000010302' and prompt_en = '';
update public.lessons set summary_en = 'Read Dana''s story: what changed her plans?' where id = '00000000-0000-4000-8000-000000000104' and summary_en = '';
update public.lessons set title_en = 'A new beginning' where id = '00000000-0000-4000-8000-000000000104' and title_en = '';
update public.lesson_materials set body_en = '## One decision, a new direction
Read the short story and answer the questions.

Last spring, Dana was working in a busy office in Astana. She liked her colleagues, but she felt that every day was the same. One evening, while she was waiting for a bus, she saw a poster for a weekend photography walk.

Dana nearly walked past it. Then she remembered the camera her grandfather had given her and signed up. During the walk, she met people who saw the city in a completely different way. Six months later, she still works at the same office — but now she also photographs local events. That rainy evening became a small turning point.' where lesson_id = '00000000-0000-4000-8000-000000000104' and body_en = '';
update public.tasks set title_kk = 'Reading check' where id = '00000000-0000-4000-8000-000000010401' and title_kk = '';
update public.tasks set title_en = 'Reading check' where id = '00000000-0000-4000-8000-000000010401' and title_en = '';
update public.tasks set prompt_en = 'Answer based on the text.' where id = '00000000-0000-4000-8000-000000010401' and prompt_en = '';
update public.lessons set summary_en = 'Listening to a TED talk and shadowing.' where id = '00000000-0000-4000-8000-000000000105' and summary_en = '';
update public.lessons set title_en = 'A 30-day experiment' where id = '00000000-0000-4000-8000-000000000105' and title_en = '';
update public.lesson_materials set body_en = '## Watch twice
The first time — for the main idea. The second time — with English subtitles, to answer the questions. Then repeat the key phrases out loud after the speaker.' where lesson_id = '00000000-0000-4000-8000-000000000105' and body_en = '';
update public.tasks set title_kk = 'Listening check' where id = '00000000-0000-4000-8000-000000010501' and title_kk = '';
update public.tasks set title_en = 'Listening check' where id = '00000000-0000-4000-8000-000000010501' and title_en = '';
update public.tasks set prompt_en = 'Answer after watching.' where id = '00000000-0000-4000-8000-000000010501' and prompt_en = '';
update public.tasks set title_kk = 'Shadowing' where id = '00000000-0000-4000-8000-000000010502' and title_kk = '';
update public.tasks set title_en = 'Shadowing' where id = '00000000-0000-4000-8000-000000010502' and title_en = '';
update public.tasks set prompt_en = 'Repeat the speaker''s key phrases with the same intonation.' where id = '00000000-0000-4000-8000-000000010502' and prompt_en = '';
update public.lessons set summary_en = 'A 60-second story about a first experience.' where id = '00000000-0000-4000-8000-000000000106' and summary_en = '';
update public.lessons set title_en = 'Tell your story' where id = '00000000-0000-4000-8000-000000000106' and title_en = '';
update public.lesson_materials set body_en = '## Your 60-second story
Tell us about a time you did something for the first time.
- **Set the scene** — where were you, what were you doing?
- **Describe the moment** — what happened, how did you feel?
- **Reflect** — what did it teach you?

First practise the model story below — a teacher will listen and give you tips.' where lesson_id = '00000000-0000-4000-8000-000000000106' and body_en = '';
update public.tasks set title_kk = 'Үлгі әңгіме' where id = '00000000-0000-4000-8000-000000010601' and title_kk = '';
update public.tasks set title_en = 'Model story' where id = '00000000-0000-4000-8000-000000010601' and title_en = '';
update public.tasks set prompt_en = 'Read the story phrase by phrase.' where id = '00000000-0000-4000-8000-000000010601' and prompt_en = '';
update public.lessons set summary_en = 'A written story of 100–120 words.' where id = '00000000-0000-4000-8000-000000000107' and summary_en = '';
update public.lessons set title_en = 'An unforgettable day' where id = '00000000-0000-4000-8000-000000000107' and title_en = '';
update public.lesson_materials set body_en = '## Write: An unforgettable day
Write 100–120 words. Use time expressions and both past tenses.

Useful linkers: **At first… / While I was… / Suddenly… / In the end…**' where lesson_id = '00000000-0000-4000-8000-000000000107' and body_en = '';
update public.tasks set title_kk = 'Your story' where id = '00000000-0000-4000-8000-000000010701' and title_kk = '';
update public.tasks set title_en = 'Your story' where id = '00000000-0000-4000-8000-000000010701' and title_en = '';
update public.tasks set prompt_en = 'Write about an unforgettable day in your life.' where id = '00000000-0000-4000-8000-000000010701' and prompt_en = '';
update public.lessons set summary_en = 'Final test for the unit.' where id = '00000000-0000-4000-8000-000000000108' and summary_en = '';
update public.lessons set title_en = 'Checkpoint' where id = '00000000-0000-4000-8000-000000000108' and title_en = '';
update public.lesson_materials set body_en = '## Unit checkpoint
A short test on grammar, reading and listening. You can take it as many times as you like — your best result is saved.' where lesson_id = '00000000-0000-4000-8000-000000000108' and body_en = '';
update public.tasks set title_kk = 'Unit check' where id = '00000000-0000-4000-8000-000000010801' and title_kk = '';
update public.tasks set title_en = 'Unit check' where id = '00000000-0000-4000-8000-000000010801' and title_en = '';
update public.courses set title_en = 'Business English' where id = '00000000-0000-4000-8000-000000000400' and title_en = '';
update public.courses set subtitle_en = 'Emails, calls and small talk with colleagues' where id = '00000000-0000-4000-8000-000000000400' and subtitle_en = '';
update public.courses set description_en = 'For people who work with international colleagues: polite emails, taking part in meetings, clarifying and making requests. A teacher checks the writing tasks.' where id = '00000000-0000-4000-8000-000000000400' and description_en = '';
update public.lessons set summary_en = 'How to ask, remind and say no politely.' where id = '00000000-0000-4000-8000-000000000401' and summary_en = '';
update public.lessons set title_en = 'Polite emails' where id = '00000000-0000-4000-8000-000000000401' and title_en = '';
update public.lesson_materials set body_en = '## Softening a request
Instead of **Send me the report** — **Could you send me the report by Friday?**

Instead of **You forgot** — **Just a quick reminder about…**

Instead of **No** — **Unfortunately, I won''t be able to… Would Thursday work instead?**' where lesson_id = '00000000-0000-4000-8000-000000000401' and body_en = '';
update public.tasks set title_kk = 'Хаттарға арналған тіркестер' where id = '00000000-0000-4000-8000-000000040101' and title_kk = '';
update public.tasks set title_en = 'Email phrases' where id = '00000000-0000-4000-8000-000000040101' and title_en = '';
update public.tasks set title_kk = 'Хат жазыңыз' where id = '00000000-0000-4000-8000-000000040102' and title_kk = '';
update public.tasks set title_en = 'Write an email' where id = '00000000-0000-4000-8000-000000040102' and title_en = '';
update public.tasks set prompt_en = 'Your manager asked for a report by Monday, but you need two more days. Write a polite email (60–90 words).' where id = '00000000-0000-4000-8000-000000040102' and prompt_en = '';

-- ===== 202611040001_kaspi_qr.sql =====
-- The school's Kaspi QR and payment link. Values already set in the admin panel are kept.
alter table public.payment_settings
  add column if not exists pay_url text not null default '';

update public.payment_settings set qr_url = '/kaspi-qr.png' where id = 1 and qr_url = '';
update public.payment_settings set pay_url = 'https://pay.kaspi.kz/pay/fnxqvpzh' where id = 1 and pay_url = '';
update public.payment_settings set recipient = 'English City (ИП НУРАХМЕТ)' where id = 1 and recipient in ('', 'English City');

-- ===== 20261122024416_whatsapp_referrals.sql =====
-- Lead collection and first-month referral tracking for English City.


create schema if not exists english_city_private;
revoke all on schema english_city_private from public;

create table public.launch_leads (
  code uuid primary key,
  whatsapp text not null unique check (whatsapp ~ '^\+[1-9][0-9]{7,14}$'),
  locale text not null check (locale in ('kk', 'ru', 'en')),
  referrer_code uuid references public.launch_leads(code) on delete set null check (referrer_code <> code),
  created_at timestamptz not null default now(),
  paid_at timestamptz,
  payment_reference text unique,
  discount_friends integer not null default 0 check (discount_friends between 0 and 4)
);

create index launch_leads_newest on public.launch_leads (created_at desc, code);
create index launch_leads_paid_referrals on public.launch_leads (referrer_code) where paid_at is not null;

alter table public.launch_leads enable row level security;
revoke all on public.launch_leads from public, anon, authenticated;
grant select (code, whatsapp, locale, referrer_code, created_at, paid_at, discount_friends)
  on public.launch_leads to authenticated;
create policy "launch leads: admins read" on public.launch_leads
  for select to authenticated using ((select public.is_admin()));

create view public.launch_lead_summary with (security_invoker = true) as
select lead.code, lead.whatsapp, lead.locale, lead.created_at, lead.paid_at, lead.discount_friends,
       (select count(*)::int from public.launch_leads friend
        where friend.referrer_code = lead.code and friend.paid_at is not null) as qualifying_friends
from public.launch_leads lead;

revoke all on public.launch_lead_summary from public, anon, authenticated;
grant select on public.launch_lead_summary to authenticated;

-- Public entry point is a narrow wrapper. Elevated functions live outside the Data API schema.
create function english_city_private.submit_launch_lead(
  whatsapp_number text, language text, friend_code uuid, new_code uuid
) returns text language plpgsql security definer set search_path = '' as $$
begin
  if whatsapp_number is null or whatsapp_number !~ '^\+[1-9][0-9]{7,14}$'
     or language is null or language not in ('kk', 'ru', 'en') or new_code is null then
    raise exception 'Invalid lead';
  end if;
  if friend_code is not null and (
    friend_code = new_code or not exists (select 1 from public.launch_leads where code = friend_code)
  ) then
    return 'badInvite';
  end if;

  insert into public.launch_leads (code, whatsapp, locale, referrer_code)
  values (new_code, whatsapp_number, language, friend_code)
  on conflict do nothing;

  -- A retry with the same code succeeds. An existing number never discloses its code.
  if exists (select 1 from public.launch_leads where whatsapp = whatsapp_number and code = new_code) then
    return 'created';
  end if;
  return 'duplicate';
end;
$$;

create function public.submit_launch_lead(
  whatsapp_number text, language text, friend_code uuid, new_code uuid
) returns text language sql security invoker set search_path = '' as $$
  select english_city_private.submit_launch_lead(whatsapp_number, language, friend_code, new_code);
$$;

create function english_city_private.record_launch_payment(
  lead_code uuid, transaction_reference text, qualifying_discount integer
) returns void language plpgsql security definer set search_path = '' as $$
declare
  eligible_friends integer;
  normalized_reference text := upper(btrim(transaction_reference));
begin
  if not public.is_admin() then
    raise exception 'Only admins can verify a payment';
  end if;
  if normalized_reference is null or char_length(normalized_reference) not between 1 and 100
     or qualifying_discount is null or qualifying_discount not between 0 and 4 then
    raise exception 'Invalid payment';
  end if;

  perform 1 from public.launch_leads where code = lead_code and paid_at is null for update;
  if not found then raise exception 'Lead not found or already paid'; end if;
  select least(count(*), 4)::int into eligible_friends
    from public.launch_leads where referrer_code = lead_code and paid_at is not null;
  if qualifying_discount > eligible_friends then
    raise exception 'Discount exceeds verified referrals';
  end if;
  update public.launch_leads
  set paid_at = now(), payment_reference = normalized_reference, discount_friends = qualifying_discount
  where code = lead_code;
end;
$$;

create function public.record_launch_payment(
  lead_code uuid, transaction_reference text, qualifying_discount integer
) returns void language sql security invoker set search_path = '' as $$
  select english_city_private.record_launch_payment(lead_code, transaction_reference, qualifying_discount);
$$;

revoke all on function english_city_private.submit_launch_lead(text, text, uuid, uuid) from public, anon, authenticated;
revoke all on function public.submit_launch_lead(text, text, uuid, uuid) from public, anon, authenticated;
revoke all on function english_city_private.record_launch_payment(uuid, text, integer) from public, anon, authenticated;
revoke all on function public.record_launch_payment(uuid, text, integer) from public, anon, authenticated;
grant usage on schema english_city_private to anon, authenticated;
grant execute on function english_city_private.submit_launch_lead(text, text, uuid, uuid) to anon, authenticated;
grant execute on function public.submit_launch_lead(text, text, uuid, uuid) to anon, authenticated;
grant execute on function english_city_private.record_launch_payment(uuid, text, integer) to authenticated;
grant execute on function public.record_launch_payment(uuid, text, integer) to authenticated;



-- ===== 20261220100000_data_api_grants.sql =====
-- Since 30 October 2026 Supabase no longer exposes new tables to the Data API by itself,
-- so the site's access is granted here. Row level security still decides which rows are visible.
grant usage on schema public to anon, authenticated;

grant select on public.plans, public.payment_settings, public.courses, public.lessons,
  public.lesson_materials, public.tasks to anon, authenticated;
grant insert, update, delete on public.plans, public.courses, public.lessons,
  public.lesson_materials, public.tasks to authenticated;
grant update on public.payment_settings to authenticated;

grant select, update on public.profiles to authenticated;
grant select, insert on public.payment_requests to authenticated;
grant select on public.subscriptions to authenticated;
grant select, insert, update, delete on public.lesson_progress, public.task_results to authenticated;
grant select, insert, update on public.submissions to authenticated;

grant execute on function public.is_admin(), public.has_access(uuid), public.can_open_lesson(uuid) to anon, authenticated;
grant execute on function public.grant_access(uuid, int, text, uuid), public.approve_payment(uuid),
  public.reject_payment(uuid, text), public.revoke_access(uuid) to authenticated;

commit;
