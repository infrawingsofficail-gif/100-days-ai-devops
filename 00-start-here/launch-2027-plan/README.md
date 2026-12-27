# Day 0: 100 Days of AI DevOps, the 2027 plan

Video: [Day 0: The 2027 AI DevOps Roadmap](https://www.youtube.com/watch?v=HQzqvOZoWc4) (public 31 Dec 2026)

Watch order: Part 1 → Part 2 → Part 3 → **Day 0** → Day 1 → … → Day 100
Previous: Part 3, Prometheus + Grafana (00-start-here/part-3-prometheus-grafana)
Next: Day 1, What DevOps really is (day-001-what-devops-is)

## The plan
One video a day at 7:30 pm IST, 1 Jan – 10 Apr 2027, six stages:

| Days | Stage |
| --- | --- |
| 1–15 | Foundations: DevOps, Linux, networking, Git, Bash, Docker, AWS basics, Terraform |
| 16–35 | Kubernetes, including EKS with Terraform |
| 36–50 | CI/CD and GitOps (Day 50: full pipeline project) |
| 51–62 | Observability and SRE |
| 63–85 | AI infrastructure (Day 85: your own AI platform on EKS) |
| 86–100 | Platform engineering and career |

## Get the code
    git clone https://github.com/infrawingsofficail-gif/100-days-ai-devops.git
    cd 100-days-ai-devops
    git pull   # each new day

## Check your tools
    bash 00-start-here/launch-2027-plan/setup-check.sh

| Tool | First used | Install |
| --- | --- | --- |
| Python 3.10+ | Day 1 | https://www.python.org/downloads/ |
| Git | Day 1 | https://git-scm.com/downloads |
| Docker | Day 6 | https://docs.docker.com/get-started/get-docker/ |
| AWS CLI v2 | Day 9 | https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html |
| Terraform | Day 14 | https://developer.hashicorp.com/terraform/install |
| kubectl | Day 16 | https://kubernetes.io/docs/tasks/tools/ |
| Helm | Day 22 | https://helm.sh/docs/intro/install/ |

On Windows, install WSL (https://learn.microsoft.com/windows/wsl/install) and run everything inside it.

## Keep the cloud bill near zero
- Days 1–8 run on your laptop and cost nothing.
- EKS control plane: $0.10 per cluster per hour (about $73 a month if left on), plus nodes.
- Set a $10 monthly budget alert before Day 9: edit the email in aws-budget/notifications.json, then run
  `bash aws-budget/create-budget.sh`.
- Every cloud day ends with its clean-up command (for example `terraform destroy`). Run it.

## Share your progress
Post one line a day with #100DaysOfAIDevOps. Tick your day in progress-tracker.md.
