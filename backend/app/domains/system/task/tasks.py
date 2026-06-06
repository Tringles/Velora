from app.domains.system.task.handlers import collect_health_snapshot
from app.integrations.celery.app import celery_app
from app.integrations.celery.task_base import VeloraTask


@celery_app.task(
    bind=True,
    base=VeloraTask,
    name="system.collect_health_snapshot",
    queue="system",
)
def collect_health_snapshot_task(self) -> dict[str, str]:
    return collect_health_snapshot()
