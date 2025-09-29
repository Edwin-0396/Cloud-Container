#!/usr/bin/env bash
set -euo pipefail

: "${AWS_REGION:?AWS_REGION environment variable must be set}"
: "${AWS_ACCOUNT_ID:?AWS_ACCOUNT_ID environment variable must be set}"

IMAGE_NAME=${IMAGE_NAME:-cloud-container-demo}
IMAGE_TAG=${IMAGE_TAG:-latest}
ECR_REPOSITORY=${ECR_REPOSITORY:-cloud-container-demo}
ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
PROJECT_ROOT=$(cd "${SCRIPT_DIR}/.." && pwd)

aws ecr describe-repositories --repository-names "${ECR_REPOSITORY}" --region "${AWS_REGION}" >/dev/null 2>&1 || \
  aws ecr create-repository --repository-name "${ECR_REPOSITORY}" --image-scanning-configuration scanOnPush=true --region "${AWS_REGION}"

aws ecr get-login-password --region "${AWS_REGION}" | docker login --username AWS --password-stdin "${ECR_REGISTRY}"

docker build -t "${IMAGE_NAME}:${IMAGE_TAG}" -f "${PROJECT_ROOT}/Dockerfile" "${PROJECT_ROOT}"
docker tag "${IMAGE_NAME}:${IMAGE_TAG}" "${ECR_REGISTRY}/${ECR_REPOSITORY}:${IMAGE_TAG}"
docker push "${ECR_REGISTRY}/${ECR_REPOSITORY}:${IMAGE_TAG}"

echo "Image pushed to ${ECR_REGISTRY}/${ECR_REPOSITORY}:${IMAGE_TAG}"
