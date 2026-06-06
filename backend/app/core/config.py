from functools import lru_cache
from urllib.parse import quote

from pydantic import AliasChoices, Field, model_validator
from pydantic_settings import BaseSettings, SettingsConfigDict

DEFAULT_DATABASE_URL = "postgresql+psycopg://velora_app_user:change-me@localhost:5432/postgres"


class Settings(BaseSettings):
    app_name: str = "Velora API"
    app_version: str = "0.1.0"
    database_url: str | None = Field(
        default=None,
        validation_alias=AliasChoices("DATABASE_URL", "database_url"),
    )
    db_user: str | None = Field(default=None, validation_alias="user")
    db_password: str | None = Field(default=None, validation_alias="password")
    db_host: str | None = Field(default=None, validation_alias="host")
    db_port: int | None = Field(default=None, validation_alias="port")
    db_name: str | None = Field(default=None, validation_alias="dbname")
    redis_url: str = Field(default="redis://localhost:6379/0", validation_alias="REDIS_URL")
    celery_broker_url: str = Field(
        default="redis://localhost:6379/0",
        validation_alias="CELERY_BROKER_URL",
    )
    celery_result_backend: str = Field(
        default="redis://localhost:6379/1",
        validation_alias="CELERY_RESULT_BACKEND",
    )
    celery_timezone: str = Field(default="Asia/Seoul", validation_alias="CELERY_TIMEZONE")
    jwt_secret: str = Field(default="change-me", validation_alias="JWT_SECRET")

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
        case_sensitive=True,
    )

    @model_validator(mode="after")
    def assemble_database_url(self) -> "Settings":
        if self.database_url:
            return self

        if all([self.db_user, self.db_password, self.db_host, self.db_port, self.db_name]):
            username = quote(self.db_user or "", safe="")
            password = quote(self.db_password or "", safe="")
            self.database_url = (
                f"postgresql+psycopg://{username}:{password}"
                f"@{self.db_host}:{self.db_port}/{self.db_name}?sslmode=require"
            )
            return self

        self.database_url = DEFAULT_DATABASE_URL
        return self


@lru_cache
def get_settings() -> Settings:
    return Settings()


settings = get_settings()
