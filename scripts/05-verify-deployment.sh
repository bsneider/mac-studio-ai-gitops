#!/bin/bash
set -e

echo "🔍 Verifying deployment..."

kubectl get nodes
kubectl get namespaces
kubectl get pods --all-namespaces

echo "✅ Verification complete!"
