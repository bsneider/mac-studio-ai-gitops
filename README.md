# Mac Studio AI/ML GitOps Platform

Complete AI/ML infrastructure with GPU acceleration, monitoring, and GitOps automation for Mac Studio.

## 🚀 Quick Start

```bash
# 1. Install dependencies
brew install k3d kubectl helm

# 2. Deploy cluster
chmod +x scripts/*.sh
./scripts/01-create-cluster.sh
./scripts/02-deploy-argocd.sh
./scripts/03-deploy-monitoring.sh
./scripts/04-deploy-ml-platform.sh

# 3. Access services (in separate terminals)
kubectl port-forward svc/argocd-server -n argocd 8081:443
kubectl port-forward svc/kube-prometheus-grafana -n monitoring 3000:80
kubectl port-forward svc/mlflow -n mlflow 5000:5000
```

## 📊 Access Points

- **ArgoCD**: http://localhost:8081 (admin / see logs for password)
- **Grafana**: http://localhost:3000 (admin / admin)
- **MLflow**: http://localhost:5000
- **JupyterHub**: http://localhost:8888
- **Ray Dashboard**: http://localhost:8265
- **Ollama**: http://localhost:11434

## 🧪 Examples

```bash
# Train a model
kubectl apply -f examples/training-job.yaml

# Use Ollama
kubectl exec -n ollama deployment/ollama -- ollama pull llama2
```

See [docs/quickstart.md](docs/quickstart.md) for full documentation.

## 📄 License

MIT License
