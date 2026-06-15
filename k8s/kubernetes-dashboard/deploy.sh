#!/usr/bin/env bash
set -euo pipefail

# Deploy the official Kubernetes Dashboard and create an admin user (for testing only).
# This script uses the upstream recommended manifest and applies the local admin user.

kubectl apply -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.7.0/aio/deploy/recommended.yaml
kubectl apply -f admin-user.yaml

echo "Kubernetes Dashboard deployed to namespace 'kubernetes-dashboard'."
echo "Retrieve token with: kubectl -n kubernetes-dashboard create token admin-user"
