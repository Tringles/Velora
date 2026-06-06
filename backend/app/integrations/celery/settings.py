from app.core.config import settings

broker_url = settings.celery_broker_url
result_backend = settings.celery_result_backend
timezone = settings.celery_timezone
task_default_queue = "default"
task_track_started = True
