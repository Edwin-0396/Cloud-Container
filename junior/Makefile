IMAGE_NAME ?= cloud-container-demo
IMAGE_TAG ?= latest
AWS_REGION ?= us-east-1
AWS_ACCOUNT_ID ?= 123456789012
ECR_REGISTRY ?= $(AWS_ACCOUNT_ID).dkr.ecr.$(AWS_REGION).amazonaws.com
ECR_REPOSITORY ?= cloud-container-demo

.PHONY: help
help:
@echo "Targets:"
@grep -E '^[a-zA-Z_-]+:.*?##' Makefile | awk 'BEGIN {FS = ":.*?##"}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

.PHONY: build
build: ## Build the Docker image locally
docker build -t $(IMAGE_NAME):$(IMAGE_TAG) -f Dockerfile .

.PHONY: run
run: ## Run the container locally
docker run --rm -it -p 8080:8080 $(IMAGE_NAME):$(IMAGE_TAG)

.PHONY: test
test: ## Run unit tests with pytest
pytest -q

.PHONY: ecr-login
ecr-login: ## Authenticate Docker with Amazon ECR registry
aws ecr get-login-password --region $(AWS_REGION) | docker login --username AWS --password-stdin $(ECR_REGISTRY)

.PHONY: push
push: build ecr-login ## Build and push the image to Amazon ECR
docker tag $(IMAGE_NAME):$(IMAGE_TAG) $(ECR_REGISTRY)/$(ECR_REPOSITORY):$(IMAGE_TAG)
docker push $(ECR_REGISTRY)/$(ECR_REPOSITORY):$(IMAGE_TAG)
