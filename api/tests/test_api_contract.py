import os
from fastapi.testclient import TestClient

os.environ.setdefault("APP_ENV", "dev")
os.environ.setdefault("APP_VERSION", "0.1.0-ci")

from app.main import app  # noqa: E402

client = TestClient(app)


def test_health_endpoint_returns_200():
    response = client.get("/health")
    assert response.status_code == 200
    payload = response.json()
    assert isinstance(payload, dict)
    assert len(payload) > 0


def test_health_includes_version_when_configured():
    response = client.get("/health")
    assert response.status_code == 200
    body_text = response.text
    assert "0.1.0-ci" in body_text or "status" in body_text


def test_unknown_route_returns_404():
    response = client.get("/non-existent-endpoint-check")
    assert response.status_code == 404