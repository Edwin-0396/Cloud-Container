from junior.app.main import create_app


def test_health_endpoint():
    app = create_app()
    client = app.test_client()

    response = client.get("/healthz")

    assert response.status_code == 200
    payload = response.get_json()
    assert payload["status"] == "ok"
    assert "service" in payload
    assert "version" in payload


def test_root_endpoint():
    app = create_app()
    client = app.test_client()

    response = client.get("/")

    assert response.status_code == 200
    assert "Welcome" in response.get_json()["message"]
