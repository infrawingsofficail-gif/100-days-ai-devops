# Part 1: EKS with Terraform, step by step

Video: [Your First AWS EKS Cluster with Terraform](https://www.youtube.com/watch?v=5uLADFhSFsM)

A VPC (2 availability zones, public + private subnets, 1 NAT gateway) and an EKS cluster with 2 × t3.medium nodes in Mumbai (`ap-south-1`), plus a demo app behind a load balancer.

```sh
terraform init
terraform apply
aws eks update-kubeconfig --region ap-south-1 --name infrawings-demo
kubectl get nodes
kubectl apply -f k8s/hello-demo.yaml
kubectl get svc hello   # open the EXTERNAL-IP in a browser
```

**Clean up the same day:** `./cleanup.sh` (deletes the Service first, so its load balancer goes, then `terraform destroy`).

**Cost (Mumbai, approximate):** about $0.25-0.30 an hour in total. A 2-hour lab is usually under $1; a forgotten month is around $200. Set an AWS Budget alert first.

Pick a Kubernetes version in EKS standard support (`kubernetes_version` in `main.tf`); extended support costs 6× more per hour.

**Next:** [Part 2: GitHub Actions to EKS](../part-2-github-actions-eks)
