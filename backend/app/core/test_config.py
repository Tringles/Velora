from app.core.config import Settings


def test_database_url_can_be_assembled_from_supabase_parameters() -> None:
    settings = Settings(
        user="postgres.project-ref",
        password="secret/with#symbols@",
        host="aws-1-ap-northeast-2.pooler.supabase.com",
        port=5432,
        dbname="postgres",
    )

    assert settings.database_url == (
        "postgresql+psycopg://postgres.project-ref:secret%2Fwith%23symbols%40"
        "@aws-1-ap-northeast-2.pooler.supabase.com:5432/postgres?sslmode=require"
    )


def test_database_url_takes_precedence_over_supabase_parameters() -> None:
    settings = Settings(
        DATABASE_URL="postgresql+psycopg://example:secret@localhost:5432/postgres",
        user="postgres.project-ref",
        password="secret",
        host="aws-1-ap-northeast-2.pooler.supabase.com",
        port=5432,
        dbname="postgres",
    )

    assert settings.database_url == "postgresql+psycopg://example:secret@localhost:5432/postgres"
