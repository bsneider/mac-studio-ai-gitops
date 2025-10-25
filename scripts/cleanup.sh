#!/bin/bash
set -e

read -p "Delete cluster? (y/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    k3d cluster delete ai-mlops
    echo "✅ Cleanup complete!"
fi
