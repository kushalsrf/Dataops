#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <image>"
  exit 1
fi
IMAGE=$1
kubectl -n codeops set image deployment/codeops-app app=${IMAGE}