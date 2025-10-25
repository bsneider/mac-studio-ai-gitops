#!/bin/bash
set -e

echo "🚀 Deploying monitoring stack..."

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -

helm upgrade --install kube-prometheus prometheus-community/kube-prometheus-stack \
    -n monitoring \
    --set grafana.adminPassword=admin \
    --set grafana.service.type=LoadBalancer \
    --wait --timeout=10m

helm upgrade --install loki grafana/loki-stack \
    -n monitoring \
    --set grafana.enabled=false \
    --wait --timeout=10m

echo "✅ Monitoring deployed!"
echo "Grafana: kubectl port-forward svc/kube-prometheus-grafana -n monitoring 3000:80"
