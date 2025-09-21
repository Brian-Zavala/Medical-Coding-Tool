from pydantic_settings import BaseSettings
from typing import Optional


class Settings(BaseSettings):
    app_name: str = "Medical Coding Tool"
    debug: bool = False
    database_url: str = "postgresql+asyncpg://user:password@localhost/medical_coding"
    secret_key: str = "your-secret-key-here-change-in-production"
    algorithm: str = "HS256"
    access_token_expire_minutes: int = 30
    cors_origins: list[str] = ["http://localhost:5173"]
    
    class Config:
        env_file = ".env"


settings = Settings()