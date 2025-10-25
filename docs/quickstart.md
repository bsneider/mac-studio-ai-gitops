# Quick Start Guide

## Installation

### Prerequisites

```bash
# Install tools
brew install k3d kubectl helm

# Verify
k3d version
kubectl version --client
helm version
```

### Deploy

```bash
# Clone repo
git clone <your-repo-url>
cd mac-studio-ai-gitops

# Make scripts executable
chmod +x scripts/*.sh

# Deploy (takes ~15 minutes)
./scripts/01-create-cluster.sh
./scripts/02-deploy-argocd.sh
./scripts/03-deploy-monitoring.sh
./scripts/04-deploy-ml-platform.sh

# Verify
./scripts/05-verify-deployment.sh
```

## Access Services

```bash
# Terminal 1: Grafana
kubectl port-forward svc/kube-prometheus-grafana -n monitoring 3000:80

# Terminal 2: MLflow
kubectl port-forward svc/mlflow -n mlflow 5000:5000

# Terminal 3: ArgoCD
kubectl port-forward svc/argocd-server -n argocd 8081:443
```

## Try Examples

```bash
# Train a model
kubectl apply -f examples/training-job.yaml
kubectl logs -f -n ml-training job/mnist-training

# Use Ollama
./examples/ollama-usage.sh
```

## Troubleshooting

```bash
# Reset everything
k3d cluster delete ai-mlops
./scripts/01-create-cluster.sh

# Check pod status
kubectl get pods --all-namespaces
kubectl describe pod <name> -n <namespace>
kubectl logs <name> -n <namespace>
```
