# Autoscaling Playbooks

This directory contains automation and documentation for two complementary scaling strategies:

1. **EKS Cluster Autoscaler** – ensures the worker node groups scale to satisfy pending pods
2. **ECS Fargate Service Auto Scaling** – dynamically adjusts task counts based on CloudWatch metrics

## 1. EKS Cluster Autoscaler

### Prerequisites

- Existing EKS cluster (>= 1.27) with managed node groups
- IAM OIDC provider configured for the cluster (`eksctl utils associate-iam-oidc-provider`)
- `eksctl`, `kubectl`, and `helm` installed locally

### Steps

1. **Create IAM role for the autoscaler**

   ```bash
   eksctl create iamserviceaccount \
     --cluster cloud-container-eks \
     --namespace kube-system \
     --name cluster-autoscaler \
     --attach-policy-arn arn:aws:iam::aws:policy/AutoScalingFullAccess \
     --override-existing-serviceaccounts \
     --approve
   ```

2. **Install the Helm chart**

   ```bash
   helm repo add autoscaler https://kubernetes.github.io/autoscaler
   helm upgrade --install cluster-autoscaler autoscaler/cluster-autoscaler \
     -n kube-system \
     -f eks-cluster-autoscaler/values.yaml
   ```

3. **Verify**

   ```bash
   kubectl -n kube-system logs deployment/cluster-autoscaler | grep -i "Cluster Autoscaler"
   ```

   Submit a workload that requests more CPU than available to watch the ASG scale.

## 2. ECS Fargate Service Auto Scaling

Terraform under `ecs-fargate-service-scaling` provisions:

- An ECS cluster on Fargate
- CloudWatch metric alarms on `RequestCountPerTarget`
- Application Auto Scaling target and policy for the ECS service

### Usage

```bash
cd ecs-fargate-service-scaling
terraform init
terraform apply -var aws_region=us-east-1
```

Once the service is deployed, use `./load-test.sh` to generate HTTP requests and watch the desired task count scale between the configured min/max capacity.
