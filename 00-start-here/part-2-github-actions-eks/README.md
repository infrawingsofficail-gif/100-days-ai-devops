# Part 2: GitHub Actions to EKS

Video: [Auto-Deploy to AWS EKS with GitHub Actions (OIDC)](https://www.youtube.com/watch?v=qfopjV5Z3OE) (public on 28 Dec 2026)

Push to `main` → GitHub Actions builds the image, pushes it to Amazon ECR, and does a rolling update on EKS. No AWS keys are stored in GitHub: the workflow logs in with OIDC.

| Path | What it is |
| --- | --- |
| `terraform/` | The Day 23 cluster plus ECR, the GitHub OIDC provider, a least-privilege deploy role and an EKS access entry (edit rights in `default` only) |
| `app/` | A tiny web page and a 2-line Dockerfile |
| `.github/workflows/deploy.yml` | The pipeline |

## Steps
1. Put this folder in your own repository: GitHub only runs workflows from `.github/workflows` at the **root** of a repo, and the workflow builds from `app/`.
2. `cd terraform && terraform init && terraform apply -var="github_repo=YOUR-USER/YOUR-REPO"`
3. Deploy the starting app once: `kubectl apply -f ../../part-1-eks-terraform/k8s/hello-demo.yaml`
4. In GitHub: Settings → Secrets and variables → Actions → **Variables** → `AWS_ROLE_ARN` = the `github_role_arn` output.
5. Change "Version 1" to "Version 2" in `app/index.html`, commit, push, and watch the Actions tab.

If the AWS login fails with `AssumeRoleWithWebIdentity`, your repository may use GitHub's newer OIDC subject format: copy the exact `sub` from GitHub's OIDC docs and pass `-var="github_subject=<exact sub>"`.

**Clean up the same day:** `kubectl delete svc hello`, then `terraform destroy` in `terraform/`.

**Previous:** [Part 1: EKS with Terraform](../part-1-eks-terraform) · **Next:** [Part 3: Prometheus + Grafana](../part-3-prometheus-grafana)
