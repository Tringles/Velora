-- Tables managed by this bootstrap contract:
-- - public.tasks

select
  id,
  task_name,
  queue_name,
  status,
  idempotency_key,
  payload,
  result,
  error_message,
  attempts,
  max_attempts,
  created_at,
  started_at,
  finished_at,
  updated_at
from public.tasks;
