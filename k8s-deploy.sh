#!/usr/bin/env bash
# Deploy readme-pagespeed-insights to the homelab k3s cluster.
# The image is built by .github/workflows/image.yml on every push to master and
# published as ghcr.io/nouverse-tech/readme-pagespeed-insights:latest, so this
# only applies the manifest and restarts the deployment to pull the newest image.
# Needs kubectl with access to the cluster.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

kubectl apply -f k8s/deployment.yaml
kubectl -n side-projects rollout restart deployment/readme-pagespeed-insights
kubectl -n side-projects rollout status deployment/readme-pagespeed-insights --timeout=180s
