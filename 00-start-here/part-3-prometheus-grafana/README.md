# Part 3: Prometheus + Grafana on EKS

Video: [Prometheus + Grafana on EKS](https://www.youtube.com/watch?v=cAFeDcbdcgY) (public 30 Dec 2026) · **Previous:** [Part 2: GitHub Actions to EKS](../part-2-github-actions-eks) · **Next:** [Day 0: the 2027 plan](../launch-2027-plan)

Give the Part 1 cluster a dashboard and one alert that matters. Needs the Part 1 cluster and the `hello` app running, plus Helm 3.

## Install
```sh
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace
kubectl get pods -n monitoring      # wait until everything is Running
```
The release name `monitoring` matters: service names start with it, and rules need the label `release: monitoring`.

## Prometheus
```sh
kubectl port-forward -n monitoring svc/monitoring-kube-prometheus-prometheus 9090
```
Open http://localhost:9090 → Status → Targets. Try the queries in [`queries.promql`](queries.promql).

## Grafana
```sh
kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
kubectl get secret -n monitoring monitoring-grafana -o jsonpath="{.data.admin-password}" | base64 -d
```
Log in as `admin`. Open Dashboards → Kubernetes / Compute Resources / Namespace (Pods), namespace `default`.

## The alert
```sh
kubectl apply -f hello-alerts.yaml
kubectl scale deployment hello --replicas=0   # Pending, then Firing after 2 minutes
kubectl scale deployment hello --replicas=3   # clears
```

## 5 common errors
| Error | Fix |
| --- | --- |
| Pods stuck in `Pending` (Insufficient memory) | Raise `desired_size` or use a bigger instance type in the Part 1 node group |
| `services "monitoring-grafana" not found` | `kubectl get svc -n monitoring` and copy the real name (it starts with your release name) |
| Rule or ServiceMonitor ignored | Add `labels: { release: monitoring }` |
| `expected type range vector` | Counters need a window: `rate(...[5m])` |
| Graphs reset when Prometheus restarts | Persistent volume (EKS needs the EBS CSI driver add-on) + `retention` |

Never expose Grafana on a public load balancer with the default login.

## Clean up the same day
`./cleanup.sh`, then Part 1's `./cleanup.sh` if you're done with the lab. The tools are free; the cluster and nodes are billed by the hour.
