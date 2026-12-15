create table if not exists public.balance_state (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null check (jsonb_typeof(data)='object'));
alter table public.balance_state enable row level security;
revoke all on public.balance_state from anon, public;
grant select,insert,update,delete on public.balance_state to authenticated;
create policy "Own workspace" on public.balance_state for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
