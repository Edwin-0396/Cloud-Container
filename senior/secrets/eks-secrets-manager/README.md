# AWS Secrets Manager CSI Driver on EKS

## Prerequisites

- EKS cluster with IAM OIDC provider
- `kubectl`, `helm`, and `eksctl`
- IAM permissions to create roles and Secrets Manager secrets

## Installation Steps

1. **Install the CSI Driver Helm chart**

   ```bash
   helm repo add aws-secrets-manager https://aws.github.io/secrets-store-csi-driver-provider-aws
   helm repo update
   helm upgrade --install aws-secrets-manager aws-secrets-manager/secrets-store-csi-driver-provider-aws \
     --namespace kube-system
   ```

2. **Create IAM role for the CSI driver**

   ```bash
   eksctl create iamserviceaccount \
     --name secrets-store-csi-driver \
     --namespace kube-system \
     --cluster cloud-container-eks \
     --attach-policy-arn arn:aws:iam::aws:policy/SecretsManagerReadWrite \
     --approve --override-existing-serviceaccounts
   ```

3. **Store a secret**

   ```bash
   aws secretsmanager create-secret \
     --name demo/webapp \
     --secret-string '{"username":"demo","password":"P@ssw0rd!"}'
   ```

4. **Deploy workload**

   Apply the manifest in `sample-app.yaml`.

   ```bash
   kubectl apply -f sample-app.yaml
   ```

   The pod mounts the secret at `/mnt/secrets-store` and exposes it via environment variables.

## Clean-up

```bash
kubectl delete -f sample-app.yaml
aws secretsmanager delete-secret --secret-id demo/webapp --force-delete-without-recovery
```
