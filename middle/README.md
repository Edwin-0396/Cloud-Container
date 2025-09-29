# Middle DevOps Engineer: Containerized Infrastructure Operations

This track focuses on maintaining and troubleshooting ECS clusters with EC2 capacity providers, autoscaling, and observability. The artefacts are ready to execute and illustrate how to operate production-ready container platforms.

## Contents

```
./terraform/          # Terraform to provision ECS cluster, ASG capacity provider, and CloudWatch Insights
./scripts/            # Helper scripts for soak testing and ECS troubleshooting
./docs/               # Runbooks and operational checklists
```

## Terraform Deployment

The Terraform in `./terraform` provisions:

- A VPC with public/private subnets
- An ECS cluster with Container Insights enabled
- An Auto Scaling group (t3.small by default) registered as a capacity provider
- An example EC2 launch template with SSM + ECS agent bootstrap
- CloudWatch log groups for ECS services
- IAM roles required for the cluster and tasks

### Usage

```bash
cd middle/terraform
terraform init
terraform apply -var aws_region=us-east-1 -var cluster_name=clusterDemo
```

Once the infrastructure is created you can register the HTTPD task definition and service using the provided `ecs-service.tf` module or via the AWS Console following the runbook in `docs/ecs-capacity-provider-runbook.md`.

## Soak Testing

- `scripts/k6-soak-test.js` – JavaScript scenario that uses k6 to generate sustained load
- `scripts/run-k6-soak-test.sh` – Shell wrapper that authenticates against the cluster service endpoint and launches k6

Example usage:

```bash
export SERVICE_ENDPOINT=http://your-load-balancer-dns
./scripts/run-k6-soak-test.sh
```

## Troubleshooting and Observability

- `docs/container-insights-queries.md` – curated CloudWatch Logs Insights queries
- `docs/runbook-troubleshooting.md` – steps for diagnosing scaling issues, failing tasks, or unhealthy EC2 instances

## Expected Outcomes

- Demonstrate scaling the Auto Scaling group from 1 to 3 instances when service demand exceeds 80% target capacity
- Validate CloudWatch Container Insights metrics (`CPUUtilization`, `MemoryUtilization`, `RunningTaskCount`)
- Capture performance logs per node using the CloudWatch agent configuration included in the launch template user data
