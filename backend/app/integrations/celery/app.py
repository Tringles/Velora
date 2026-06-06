from celery import Celery

from app.core.config import settings
from app.integrations.celery.beat_schedule import beat_schedule

celery_app = Celery(
    "velora",
    broker=settings.celery_broker_url,
    backend=settings.celery_result_backend,
    include=["app.domains.system.task.tasks"],
)

celery_app.conf.update(
    beat_schedule=beat_schedule,
    task_default_queue="default",
    task_track_started=True,
    timezone=settings.celery_timezone,
)
