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
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5500",
        "http://127.0.0.1:5500",
        "http://localhost:8000",
        "http://127.0.0.1:8000",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)