# syntax=docker/dockerfile:1
FROM python:3.11-slim

LABEL maintainer="Cloud Container Consultancy" \
      org.opencontainers.image.title="cloud-container-demo" \
      org.opencontainers.image.description="Parent container image for Cloud Container demo application" \
      org.opencontainers.image.version="1.0.0"

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PORT=8080

WORKDIR /opt/app

COPY app/requirements.txt requirements.txt
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/
COPY app/main.py ./main.py

EXPOSE ${PORT}

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s CMD curl -f http://localhost:${PORT}/healthz || exit 1

CMD ["python", "main.py"]
