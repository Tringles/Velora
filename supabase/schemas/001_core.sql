create extension if not exists pgcrypto;

create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  task_name text not null,
  queue_name text not null,
  status text not null,
  idempotency_key text,
  payload jsonb not null default '{}'::jsonb,
  result jsonb,
  error_message text,
  attempts integer not null default 0,
  max_attempts integer not null default 3,
  created_at timestamptz not null default now(),
  started_at timestamptz,
  finished_at timestamptz,
  updated_at timestamptz not null default now(),
  constraint tasks_status_check check (
    status in ('queued', 'running', 'succeeded', 'failed', 'retrying', 'cancelled')
  )
);

create unique index if not exists tasks_idempotency_key_idx
  on public.tasks (idempotency_key)
  where idempotency_key is not null;

create index if not exists tasks_status_created_at_idx
  on public.tasks (status, created_at desc);

alter table public.tasks enable row level security;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists tasks_set_updated_at on public.tasks;
create trigger tasks_set_updated_at
before update on public.tasks
for each row execute function public.set_updated_at();
