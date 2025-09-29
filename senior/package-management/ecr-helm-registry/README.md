# Centralized Package Management with Amazon ECR

Amazon ECR can host both container images and Helm charts. This playbook shows how to bootstrap an organizational registry that feeds EKS clusters.

## Steps

1. **Create an ECR repository for Helm charts**

   ```bash
   aws ecr create-repository \
     --repository-name platform/charts \
     --image-tag-mutability IMMUTABLE \
     --encryption-configuration encryptionType=KMS
   ```

2. **Authenticate Helm against ECR**

   ```bash
   export AWS_REGION=us-east-1
   export ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
   aws ecr get-login-password --region $AWS_REGION | helm registry login \
     --username AWS --password-stdin ${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com
   ```

3. **Publish a chart**

   ```bash
   helm package charts/sample-app
   helm push sample-app-0.1.0.tgz oci://${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/platform/charts
   ```

4. **Consume from EKS**

   ```bash
   helm upgrade --install sample-app oci://${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/platform/charts/sample-app \
     --version 0.1.0
   ```

5. **Governance**

   Use lifecycle policies to expire unused versions and repository policies to scope read/write access per environment. See `policies/` for examples.
