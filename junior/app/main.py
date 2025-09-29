from __future__ import annotations

import os
from dataclasses import dataclass
from typing import Any, Dict

from flask import Flask, jsonify


APP_NAME = os.getenv("APP_NAME", "Cloud Container Demo")
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")


def create_app() -> Flask:
    app = Flask(__name__)

    @dataclass
    class HealthStatus:
        status: str
        service: str
        version: str

        def asdict(self) -> Dict[str, Any]:
            return {
                "status": self.status,
                "service": self.service,
                "version": self.version,
            }

    @app.get("/")
    def root() -> Any:
        return jsonify({"message": f"Welcome to {APP_NAME}!"})

    @app.get("/healthz")
    def health() -> Any:
        health_status = HealthStatus(status="ok", service=APP_NAME, version=APP_VERSION)
        return jsonify(health_status.asdict())

    return app


app = create_app()


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", "8080")))
