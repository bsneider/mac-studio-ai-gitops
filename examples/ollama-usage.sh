#!/bin/bash

echo "🦙 Ollama Usage Examples"

# Wait for Ollama
kubectl wait --for=condition=Ready pods -l app=ollama -n ollama --timeout=300s

OLLAMA_POD=$(kubectl get pod -n ollama -l app=ollama -o jsonpath='{.items[0].metadata.name}')

# Pull model
echo "📥 Pulling llama2 model..."
kubectl exec -n ollama $OLLAMA_POD -- ollama pull llama2

# Query model
echo "💬 Querying model..."
kubectl exec -n ollama $OLLAMA_POD -- ollama run llama2 "What is machine learning?"

echo "✅ Complete!"
