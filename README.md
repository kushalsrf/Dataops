# CodeOps — Platform Engineer Scaffold

This repository is a production-like scaffold demonstrating a Platform Engineer skillset:
- Terraform (AWS) for VPC, EKS, RDS
- Kubernetes (Helm chart + raw manifests)
- Containerized FastAPI application (Docker)
- CI/CD (GitHub Actions)
- GitOps-friendly Helm values (ArgoCD/Flux ready)
- Observability: Prometheus, Grafana, Loki (+ Promtail)
- Secrets: External Secrets Operator (AWS SSM/Secrets Manager)
- Automation scripts to bootstrap the environment

**How to use**
1. Fill in required `terraform/terraform.tfvars` values (bucket names, ARNs, region).
2. Run `scripts/bootstrap.sh` (requires AWS CLI configured).
3. Build and push container, update Helm values, and deploy via `scripts/deploy.sh`.

> This scaffold is intended for interview/demo purposes. Replace placeholder values (passwords, ARNs) before production use.