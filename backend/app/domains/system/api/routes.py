from fastapi import APIRouter

from app.domains.system.schema.health import HealthResponse
from app.domains.system.service.health import get_health

router = APIRouter(tags=["system"])


@router.get("/health", response_model=HealthResponse)
def health() -> HealthResponse:
    return get_health()


@router.get("/v1/health", response_model=HealthResponse)
def versioned_health() -> HealthResponse:
    return get_health()
