# AWS App Mesh with Amazon EKS

This guide provisions a mesh for east-west traffic management and observability between services running on EKS.

## Components

- `mesh.yaml` – App Mesh resources (mesh, virtual nodes, virtual routers, routes)
- `colorteller/` – Sample services (blue/green) instrumented with Envoy sidecars
- `observability/` – CloudWatch Container Insights and X-Ray configuration snippets

## Deployment Steps

1. **Create the mesh and virtual services**

   ```bash
   aws appmesh create-mesh --mesh-name cloud-container-mesh --spec file://mesh.yaml
   ```

2. **Bootstrap EKS namespace and IAM roles**

   ```bash
   kubectl apply -f namespace.yaml
   kubectl apply -f colorteller/virtual-node.yaml
   kubectl apply -f colorteller/deployments.yaml
   ```

3. **Enable Envoy injection**

   ```bash
   kubectl label namespace appmesh-demo appmesh.k8s.aws/sidecarInjectorWebhook=enabled
   ```

4. **Observe traffic**

   - Send requests to the `color-gateway` service
   - Use App Mesh metrics in CloudWatch and X-Ray traces to evaluate retries, latency, and per-color traffic splits

5. **Traffic Shifting**

   Update the route weights in `mesh.yaml` and apply the changes using `aws appmesh update-route`.

## Clean-up

```bash
kubectl delete namespace appmesh-demo
aws appmesh delete-mesh --mesh-name cloud-container-mesh
```
