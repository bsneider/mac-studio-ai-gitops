#!/bin/bash
set -e

echo "🚀 Deploying ML platform..."

kubectl apply -f infrastructure/namespaces/
kubectl apply -f ml-platform/jupyterhub/
kubectl apply -f ml-platform/mlflow/
kubectl apply -f ml-platform/ollama/

helm repo add kuberay https://ray-project.github.io/kuberay-helm/
helm repo update
helm upgrade --install kuberay-operator kuberay/kuberay-operator -n ray-system --create-namespace --wait
kubectl apply -f ml-platform/ray-serve/

echo "✅ ML platform deployed!"
