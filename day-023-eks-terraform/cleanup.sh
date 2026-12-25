#!/usr/bin/env sh
# Delete everything the same day. Order matters.
set -e
kubectl delete svc hello --ignore-not-found     # removes the load balancer Kubernetes created
kubectl delete deployment hello --ignore-not-found
terraform destroy
