# Troubleshooting ECS EC2 Capacity Provider

## Symptom: Tasks stuck in `PENDING`

1. Verify Auto Scaling group capacity:
   ```bash
   aws autoscaling describe-auto-scaling-groups --auto-scaling-group-names $(terraform output -raw autoscaling_group_name)
   ```
2. Check ECS agent logs:
   ```bash
   aws logs tail /ecs/$(terraform output -raw cluster_name)/system --since 10m
   ```
3. Ensure IAM instance profile is attached and has the `AmazonEC2ContainerServiceforEC2Role` policy.

## Symptom: Cluster does not scale beyond one instance

- Confirm capacity provider managed scaling is enabled with target capacity 80%.
- Inspect CloudWatch alarm `TargetTracking-<capacity-provider>` created by ECS.
- Validate service desired count (`15`) is greater than current running tasks.

## Symptom: HTTP 5xx during soak test

- Review load balancer target group health checks:
  ```bash
  aws elbv2 describe-target-health --target-group-arn $(terraform output -raw httpd_service_target_group_arn)
  ```
- Confirm security groups allow inbound traffic from the load balancer to the tasks.
- Use `aws ecs describe-tasks` to inspect stopped tasks for exit codes.

## Symptom: Missing metrics in Container Insights

- Ensure ECS cluster setting `containerInsights=enabled` (Terraform enables it).
- Validate CloudWatch agent is running on EC2 instances (`sudo systemctl status amazon-cloudwatch-agent`).
- Check IAM permissions for `CloudWatchAgentServerPolicy` if additional metrics are required.

## Post-Mortem Checklist

- Capture timeline of scaling events from CloudTrail.
- Document k6/JMeter load settings and any anomalies.
- Create follow-up actions to tune scaling thresholds or increase instance types if necessary.
