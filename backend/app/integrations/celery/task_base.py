from celery import Task


class VeloraTask(Task):
    autoretry_for = (Exception,)
    max_retries = 3
    retry_backoff = True
    retry_jitter = True
    soft_time_limit = 300
    time_limit = 330
