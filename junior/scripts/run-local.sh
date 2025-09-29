#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME=${IMAGE_NAME:-cloud-container-demo}
IMAGE_TAG=${IMAGE_TAG:-latest}

if ! docker image inspect "${IMAGE_NAME}:${IMAGE_TAG}" >/dev/null 2>&1; then
  echo "Image ${IMAGE_NAME}:${IMAGE_TAG} not found locally. Building..."
  docker build -t "${IMAGE_NAME}:${IMAGE_TAG}" -f "$(dirname "$0")/../Dockerfile" "$(dirname "$0")/.."
fi

echo "Starting container..."
docker run --rm -it -p 8080:8080 "${IMAGE_NAME}:${IMAGE_TAG}"
