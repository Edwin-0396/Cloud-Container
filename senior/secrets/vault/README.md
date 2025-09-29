# HashiCorp Vault on EKS via Helm

This guide mirrors the official HashiCorp tutorial adapted for interview-ready automation.

## Steps

1. **Create an S3 bucket and KMS key for auto-unseal**

   ```bash
   aws kms create-key --description "vault-unseal"
   aws s3api create-bucket --bucket cloud-container-vault --create-bucket-configuration LocationConstraint=us-east-1
   ```

2. **Install Vault using Helm**

   ```bash
   helm repo add hashicorp https://helm.releases.hashicorp.com
   helm upgrade --install vault hashicorp/vault \
     --namespace vault \
     --create-namespace \
     -f values.yaml
   ```

3. **Initialize and Unseal**

   ```bash
   kubectl exec -n vault vault-0 -- vault status
   ```

   The provided values use Raft storage with integrated auto-unseal using the KMS key.

4. **Configure Kubernetes Auth**

   ```bash
   kubectl exec -n vault vault-0 -- vault auth enable kubernetes
   kubectl exec -n vault vault-0 -- vault write auth/kubernetes/config \
     token_reviewer_jwt=@/var/run/secrets/kubernetes.io/serviceaccount/token \
     kubernetes_host=https://$KUBERNETES_PORT_443_TCP_ADDR:443 \
     kubernetes_ca_cert=@/var/run/secrets/kubernetes.io/serviceaccount/ca.crt
   ```

5. **Inject Secrets into Pods**

   Use Vault Agent Injector as defined in `values.yaml`. Annotate workloads with `vault.hashicorp.com/agent-inject: "true"` and provide the secret path.

## Clean-up

```bash
helm uninstall vault -n vault
aws s3 rb s3://cloud-container-vault --force
```
