# Cloud Container Playbooks

This repository is a portfolio-ready collection of DevOps playbooks, infrastructure-as-code assets, and operational runbooks that demonstrate how to deliver, scale, secure, and observe containerized workloads on Amazon Web Services. Each section aligns with expectations for progressively senior DevOps roles.

## Repository Structure

```
.
├── junior/                     # Parent container image build, test, and publish assets
├── middle/                     # ECS cluster automation, scaling, and observability runbooks
├── senior/                     # Advanced topics: autoscaling, secrets, package management, service mesh
└── lead/                       # Migration playbook for modernizing workloads into containers
```

## Getting Started

- Explore each directory in order of seniority.
- Use the provided automation (`Makefile`, `scripts/`, `terraform/`, and `helm/` values) as working examples that can be executed in a real AWS environment.
- Combine the documentation with interview conversations or technical assessments to demonstrate hands-on proficiency.

> **Note**
>
> Some artefacts (for example, Terraform configurations and Helm values) require an AWS account with appropriate permissions. Follow the security guidance in each module before running them in production environments.

## Tooling

- Docker 24+
- AWS CLI v2
- Terraform 1.6+
- Helm 3.13+
- kubectl 1.29+
- k6 or Apache JMeter for soak testing

## Contributing

This repository is intentionally lightweight so that it can be easily cloned, customized, and extended. Feel free to adapt the examples to align with specific customer or employer environments.
