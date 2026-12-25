#!/usr/bin/env bash
# Removes the monitoring stack. To delete the whole lab, also run Part 1's cleanup.sh.
set -euo pipefail
kubectl delete -f hello-alerts.yaml --ignore-not-found
helm uninstall monitoring -n monitoring || true
kubectl delete namespace monitoring --ignore-not-found
kubectl get crd -o name | grep monitoring.coreos.com | xargs -r kubectl delete
