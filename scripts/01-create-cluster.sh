#!/bin/bash
set -e

echo "🚀 Creating k3d cluster for Mac Studio..."

if k3d cluster list | grep -q "ai-mlops"; then
    echo "⚠️  Cluster 'ai-mlops' already exists"
    echo "Delete it with: k3d cluster delete ai-mlops"
    exit 1
fi

k3d cluster create ai-mlops \
    --servers 1 \
    --agents 2 \
    --port 8081:8080@loadbalancer \
    --port 3000:3000@loadbalancer \
    --port 9090:9090@loadbalancer \
    --port 5000:5000@loadbalancer \
    --port 8888:8888@loadbalancer \
    --port 8265:8265@loadbalancer \
    --port 11434:11434@loadbalancer \
    --api-port 6443 \
    --k3s-arg "--disable=traefik@server:*"

echo "✅ Cluster created!"
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl get nodes
