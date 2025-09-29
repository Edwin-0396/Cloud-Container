# ECS Capacity Provider Runbook

This runbook mirrors the AWS Console steps from the challenge statement while providing CLI equivalents.

## 1. Create the ECS Cluster (Console)

1. Open the **ECS** console and choose **Create cluster**.
2. Select **EC2 Linux + Networking**.
3. Specify the cluster name (`clusterDemo`).
4. Choose instance type `t2.micro`, 1 instance.
5. Select or create a key pair.
6. Pick the existing VPC and subnets created via Terraform.
7. Create a new security group that allows inbound HTTP.
8. Set the container instance IAM role to `ecsInstanceRole`.
9. Submit the wizard.

### CLI Equivalent

```bash
aws ecs create-cluster \
  --cluster-name clusterDemo \
  --capacity-providers FARGATE FARGATE_SPOT \
  --default-capacity-provider-strategy '[{"capacityProvider":"FARGATE","weight":1}]'
```

> Replace with the EC2 capacity provider created by Terraform when using the IaC workflow.

## 2. Create the Task Definition

1. Navigate to **Task definitions** → **Create new task definition**.
2. Select **EC2** launch type.
3. Family: `httpd-task`
4. Container name: `httpd-demo`
5. Image: `httpd:latest`
6. Port mappings: 80 → 80
7. Log configuration: CloudWatch logs with `/ecs/clusterDemo/httpd-task`
8. Create the task definition.

### CLI Equivalent

```bash
aws ecs register-task-definition \
  --family httpd-task \
  --network-mode awsvpc \
  --requires-compatibilities EC2 \
  --cpu "256" --memory "512" \
  --execution-role-arn arn:aws:iam::<account>:role/clusterDemo-ecs-task-execution-role \
  --container-definitions file://container-definition.json
```

The Terraform module `modules/httpd-service` automatically generates this definition.

## 3. Create Capacity Provider

1. From the ECS cluster, select the Auto Scaling group created for your instances.
2. Disable managed termination protection.
3. Set target capacity to 80%.

### CLI Equivalent

```bash
aws ecs create-capacity-provider \
  --name clusterDemo-capacity-provider \
  --auto-scaling-group-provider file://asg-provider.json
```

## 4. Update Cluster Default Strategy

In the console, choose the cluster → **Update cluster** → set default capacity provider strategy to use the newly created provider with weight 1.

With Terraform this is handled by `aws_ecs_cluster_capacity_providers`.

## 5. Scale Out Test

1. Deploy the ECS service using the registered task definition with desired count 15.
2. Open **CloudWatch → Container Insights → Performance monitoring**.
3. Launch k6 or JMeter using the helper script to generate load.
4. Watch the Auto Scaling group scale out to 3 instances.

## 6. Clean-up

```bash
terraform destroy
```

or delete the service and cluster from the console to avoid costs.
