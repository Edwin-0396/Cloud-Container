# Junior DevOps Engineer: Parent Container Image

This module contains a minimal Flask web application and reusable automation assets for building, testing, and publishing a parent Docker image to Amazon Elastic Container Registry (ECR).

## Repository Layout

```
./app/                # Flask application source code
./tests/              # Pytest unit tests that can be executed without Docker
Dockerfile            # Container definition used for the base/parent image
Makefile              # Helper targets to build, run, test, and push the image
scripts/              # Bash automation to run locally and publish to ECR
```

## Prerequisites

- Docker Engine 24+
- Python 3.11 with `pip` and `pytest`
- AWS CLI v2 configured with credentials that can push to ECR

## Local Development Workflow

1. **Install dependencies for local testing**

   ```bash
   python -m venv .venv
   source .venv/bin/activate
   pip install -r app/requirements.txt pytest
   ```

2. **Run tests**

   ```bash
   pytest -q
   ```

3. **Build the parent image**

   ```bash
   cd junior
   make build IMAGE_TAG=dev
   ```

4. **Run the container locally**

   ```bash
   make run IMAGE_TAG=dev
   ```

   Access the service:

   - `GET http://localhost:8080/` – welcome message
   - `GET http://localhost:8080/healthz` – JSON health payload

5. **Push to ECR**

   ```bash
   export AWS_REGION=us-east-1
   export AWS_ACCOUNT_ID=123456789012
   make push IMAGE_TAG=2024-01-01
   ```

   Alternatively use the fully automated script:

   ```bash
   export AWS_REGION=us-east-1
   export AWS_ACCOUNT_ID=123456789012
   export IMAGE_TAG=2024-01-01
   ./scripts/push-to-ecr.sh
   ```

   The script will create the repository if it does not already exist and enable image scanning on push.

## Verifying the Container Locally

```bash
./scripts/run-local.sh
```

Once the container is up, open another terminal and execute:

```bash
curl -s http://localhost:8080/ | jq
curl -s http://localhost:8080/healthz | jq
```

Both commands should return HTTP 200 responses.

## Publishing Checklist

- [ ] Tests pass locally (`make test`)
- [ ] Container builds successfully (`make build`)
- [ ] Health checks return `status=ok` locally
- [ ] Image is available in the target ECR repository (`aws ecr describe-images ...`)

## Extending the Image

This Dockerfile is intended to be used as a parent/base image. Downstream Dockerfiles can import it with:

```dockerfile
FROM <aws_account_id>.dkr.ecr.<region>.amazonaws.com/cloud-container-demo:2024-01-01

# Additional layers here
```

Automated pipelines can reference the Makefile targets or scripts in this directory to build and promote derivative images.
