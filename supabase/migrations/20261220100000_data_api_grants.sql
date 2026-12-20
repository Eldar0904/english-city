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
