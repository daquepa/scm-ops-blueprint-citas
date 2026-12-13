import os
from fastapi import FastAPI

app = FastAPI(
    title="Citas Odontologicas API",
    version=os.getenv("APP_VERSION", "0.1.0"),
)


@app.get("/health")
def health_check() -> dict[str, str]:
    return {
        "status": "ok",
        "environment": os.getenv("APP_ENV", "dev"),
        "version": os.getenv("APP_VERSION", "0.1.0"),
    }