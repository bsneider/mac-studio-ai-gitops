#!/bin/bash
set -e

echo "🚀 Deploying ArgoCD..."

kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo "⏳ Waiting for ArgoCD..."
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=600s

echo "✅ ArgoCD deployed!"
echo "Access: kubectl port-forward svc/argocd-server -n argocd 8081:443"
echo "Password: $(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d)"
