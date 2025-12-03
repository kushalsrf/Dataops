#!/usr/bin/env bash
set -euo pipefail

# Expects: TFSTATE_BUCKET, TFSTATE_LOCK_TABLE, AWS_REGION, EKS_CLUSTER_NAME
export TFSTATE_BUCKET=${TFSTATE_BUCKET:-""}
export TFSTATE_LOCK_TABLE=${TFSTATE_LOCK_TABLE:-""}
export AWS_REGION=${AWS_REGION:-"us-east-1"}
export EKS_CLUSTER_NAME=${EKS_CLUSTER_NAME:-"codeops-eks"}

echo "1. Initializing Terraform..."
cd terraform
terraform init
terraform apply -var="tfstate_bucket=${TFSTATE_BUCKET}" -var="tfstate_lock_table=${TFSTATE_LOCK_TABLE}" -var="aws_region=${AWS_REGION}" -auto-approve

echo "2. Updating kubeconfig..."
aws eks --region ${AWS_REGION} update-kubeconfig --name ${EKS_CLUSTER_NAME}

echo "3. Create namespace and deploy X components..."
kubectl apply -f ../k8s/namespace.yaml

echo "4. (Optional) Install ingress controller and external-secrets via upstream manifests."
echo "kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.7.1/deploy/static/provider/aws/deploy.yaml"
echo "kubectl apply -f https://github.com/external-secrets/external-secrets/releases/latest/download/crds.yaml"