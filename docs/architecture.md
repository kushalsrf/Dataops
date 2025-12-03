# Architecture Overview

Layers:
1. **Infrastructure (Terraform)**: VPC, Subnets, EKS cluster, Nodegroups, RDS Postgres, S3 for tfstate, DynamoDB for locks.
2. **Platform (Kubernetes)**: App deployed via Helm chart, LoadBalancer Service + Ingress (NGINX), HPA for autoscaling.
3. **Observability**: Prometheus (metrics), Grafana (dashboards), Loki + Promtail (logs), Jaeger (optional, not included by default).
4. **Secrets**: ExternalSecrets Operator reads secrets from AWS SSM/Secrets Manager into Kubernetes Secrets.
5. **CI/CD**: GitHub Actions builds image, pushes to GHCR, updates Helm values (image tag) and commits back. ArgoCD/Flux can reconcile Git -> Cluster.

Key design points:
- Declarative infra (Terraform) and declarative deployments (Helm + GitOps).
- Least privilege via IRSA (recommended).
- Observability-first: metrics, logs, and health probes to enable SLOs and alerting.