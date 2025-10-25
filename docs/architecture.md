# Architecture Overview

## System Design

```
Mac Studio
├── k3d Kubernetes Cluster
│   ├── ArgoCD (GitOps)
│   ├── Prometheus + Grafana (Monitoring)
│   ├── Loki (Logging)
│   ├── Alertmanager (Alerts)
│   ├── JupyterHub (Notebooks)
│   ├── MLflow (Experiment Tracking)
│   ├── Ray Serve (Model Serving)
│   └── Ollama (LLM Inference)
└── Metal GPU (MLX/PyTorch MPS)
```

## Components

### Infrastructure
- **k3d**: Lightweight Kubernetes in Docker
- **ArgoCD**: GitOps continuous delivery

### Observability
- **Prometheus**: Metrics collection
- **Grafana**: Dashboards
- **Loki**: Log aggregation
- **Alertmanager**: Alert routing

### ML Platform
- **JupyterHub**: Interactive notebooks
- **MLflow**: Experiment tracking
- **Ray Serve**: Model serving
- **Ollama**: Local LLMs

## Networking

| Service | Port | Access |
|---------|------|--------|
| ArgoCD | 8081 | http://localhost:8081 |
| Grafana | 3000 | http://localhost:3000 |
| MLflow | 5000 | http://localhost:5000 |
| JupyterHub | 8888 | http://localhost:8888 |
| Ray | 8265 | http://localhost:8265 |
| Ollama | 11434 | http://localhost:11434 |

## Storage

- JupyterHub: 10Gi
- MLflow: 50Gi
- Ollama: 100Gi
- Prometheus: 20Gi
- Loki: 20Gi

All use k3d's local-path provisioner.

## GPU Utilization

Mac Studio GPU is accessible via:
- MLX for ML training
- PyTorch MPS for deep learning
- Unified memory architecture (no copying)
