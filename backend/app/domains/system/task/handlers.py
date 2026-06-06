from app.domains.system.service.health import get_health


def collect_health_snapshot() -> dict[str, str]:
    return get_health().model_dump()
