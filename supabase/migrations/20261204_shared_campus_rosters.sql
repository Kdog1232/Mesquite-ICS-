begin;

drop policy teacher_adds_to_own_class on public.class_roster;
create policy staff_adds_to_roster on public.class_roster for insert to authenticated
  with check ((select auth.uid()) is not null);

create or replace function public.remove_class_student(p_student_id text)
returns void
language plpgsql
security definer
set search_path = ''
as $function$
begin
  if auth.uid() is null then
    raise exception 'Staff sign-in required' using errcode = '42501';
  end if;

  perform pg_advisory_xact_lock(hashtextextended(p_student_id, 0));

  if exists (
    select 1 from public.student_status where student_id = p_student_id and status = 'OUT'
  ) then
    raise exception 'Check the student back in before removing them' using errcode = '23514';
  end if;

  delete from public.class_roster where id = p_student_id;
end
$function$;

revoke all on function public.remove_class_student(text) from public, anon;
grant execute on function public.remove_class_student(text) to authenticated;

revoke select on public.teacher_classes from authenticated;

commit;
