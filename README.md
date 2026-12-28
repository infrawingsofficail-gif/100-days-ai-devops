# 100 Days of AI DevOps

[![YouTube](https://img.shields.io/badge/YouTube-InfraWings-red?logo=youtube)](https://www.youtube.com/@InfraWings) [![GitHub stars](https://img.shields.io/github/stars/infrawingsofficail-gif/100-days-ai-devops?style=social)](https://github.com/infrawingsofficail-gif/100-days-ai-devops/stargazers) [![Day 1 pipeline](https://github.com/infrawingsofficail-gif/100-days-ai-devops/actions/workflows/day-001-pipeline.yml/badge.svg)](https://github.com/infrawingsofficail-gif/100-days-ai-devops/actions)

⭐ **Star this repo** to follow along, and tick off each day in the free [100-day checklist](00-start-here/launch-2027-plan/progress-tracker.md).

One video a day, from **1 January to 10 April 2027**, on the [InfraWings YouTube channel](https://www.youtube.com/@InfraWings). Each day explains one DevOps or AI-infrastructure idea with an everyday example, then shows the real commands. This repo holds the code for every day.

## Watch in this order

| # | Video | Code |
| --- | --- | --- |
| Part 1 | [Your First AWS EKS Cluster with Terraform](https://www.youtube.com/watch?v=5uLADFhSFsM) | [part-1-eks-terraform](00-start-here/part-1-eks-terraform) |
| Part 2 | [Auto-Deploy to EKS with GitHub Actions](https://www.youtube.com/watch?v=qfopjV5Z3OE) (public 28 Dec 2026) | [part-2-github-actions-eks](00-start-here/part-2-github-actions-eks) |
| Part 3 | [Prometheus + Grafana on EKS](https://www.youtube.com/watch?v=cAFeDcbdcgY) (public 30 Dec 2026) | [part-3-prometheus-grafana](00-start-here/part-3-prometheus-grafana) |
| Day 0 | [The 2027 AI DevOps Roadmap](https://www.youtube.com/watch?v=HQzqvOZoWc4) (public 31 Dec 2026) | [launch-2027-plan](00-start-here/launch-2027-plan) |
| Day 1 onward | The 100 days below, one a day from 1 Jan 2027, each building on the one before | `day-NNN-topic` folders, added as each video goes live |

Parts 2 and 3 use the cluster from Part 1, so do them in that order. Days 23 and 37 come back to these topics in more depth.

## How to use it
- Each day has its own folder, `day-NNN-topic`, numbered in the order the videos go out, with a README, the code, and clean-up steps.
- Anything that creates cloud resources costs money by the hour. Every folder says how to delete it, so do that the same day.
- Never commit access keys or `.tfvars` files. The pipelines here use OIDC, so no AWS keys are stored in GitHub.

## The 100 days

The five tracks are: Foundations (days 1-15), Kubernetes (16-35), CI/CD & GitOps (36-50), Observability & SRE (51-62), AI infrastructure (63-85), and Platform engineering & career (86-100).

| Day | Date (IST, 7:30 pm) | Topic | Everyday example | Code |
| --- | --- | --- | --- | --- |
| 1 | Fri 01 Jan | [What DevOps really is](https://www.youtube.com/watch?v=BRqziPzjgMw) | a restaurant kitchen team | [day-001](day-001-what-devops-is) |
| 2 | Sat 02 Jan | [Linux in 10 minutes](https://www.youtube.com/watch?v=JOwSFR7WQNc) | a house with rooms and keys | [day-002](day-002-linux-in-10-minutes) |
| 3 | Sun 03 Jan | Networking: IP, DNS and ports | postal addresses and flat numbers | coming |
| 4 | Mon 04 Jan | Git and GitHub | save points in a video game | coming |
| 5 | Tue 05 Jan | Bash scripting for automation | a washing-machine program | coming |
| 6 | Wed 06 Jan | Docker containers | a packed lunch box | coming |
| 7 | Thu 07 Jan | Dockerfile best practices | a packing list | coming |
| 8 | Fri 08 Jan | Docker Compose | a tiffin with compartments | coming |
| 9 | Sat 09 Jan | Cloud basics: AWS regions and accounts | renting vs owning a house | coming |
| 10 | Sun 10 Jan | IAM users, roles and policies | office ID cards | coming |
| 11 | Mon 11 Jan | VPC networking | a gated community | coming |
| 12 | Tue 12 Jan | EC2 and load balancers | a taxi stand | coming |
| 13 | Wed 13 Jan | S3 storage | warehouse lockers | coming |
| 14 | Thu 14 Jan | Terraform basics | a house blueprint | coming |
| 15 | Fri 15 Jan | Terraform state and modules | a bank passbook | coming |
| 16 | Sat 16 Jan | Kubernetes in 10 minutes | a restaurant manager | coming |
| 17 | Sun 17 Jan | Pods and Deployments | cooks and a standing order | coming |
| 18 | Mon 18 Jan | Services and Ingress | a hotel front desk | coming |
| 19 | Tue 19 Jan | ConfigMaps and Secrets | recipe cards and a locker | coming |
| 20 | Wed 20 Jan | Storage: volumes and claims | reserved parking slots | coming |
| 21 | Thu 21 Jan | Namespaces and RBAC | apartment floors and keys | coming |
| 22 | Fri 22 Jan | Helm charts | meal kits | coming |
| 23 | Sat 23 Jan | EKS with Terraform, step by step | opening a restaurant branch | [Part 1](00-start-here/part-1-eks-terraform) |
| 24 | Sun 24 Jan | Liveness and readiness probes | a doctor's check-up | coming |
| 25 | Mon 25 Jan | Autoscaling pods (HPA) | opening extra billing counters | coming |
| 26 | Tue 26 Jan | Autoscaling nodes (Karpenter) | an on-demand taxi fleet | coming |
| 27 | Wed 27 Jan | Requests and limits | plate size at a buffet | coming |
| 28 | Thu 28 Jan | Kubernetes networking and CNI | city roads and signals | coming |
| 29 | Fri 29 Jan | Debugging pods: 5 common errors | a car mechanic's checklist | coming |
| 30 | Sat 30 Jan | Jobs and CronJobs | an alarm clock | coming |
| 31 | Sun 31 Jan | StatefulSets and databases | numbered seats on a train | coming |
| 32 | Mon 01 Feb | Kubernetes security basics | a building security guard | coming |
| 33 | Tue 02 Feb | Pod Identity for AWS access | a hotel key card | coming |
| 34 | Wed 03 Feb | Network policies | society gate rules | coming |
| 35 | Thu 04 Feb | Upgrading clusters safely | renovating while living in the house | coming |
| 36 | Fri 05 Feb | CI/CD explained | a factory assembly line | coming |
| 37 | Sat 06 Feb | GitHub Actions to EKS | a recipe card that runs itself | [Part 2](00-start-here/part-2-github-actions-eks) |
| 38 | Sun 07 Feb | Testing in pipelines (QA to DevOps) | quality checks at a factory | coming |
| 39 | Mon 08 Feb | Container image scanning | an airport baggage scanner | coming |
| 40 | Tue 09 Feb | GitOps with Argo CD | a GPS that keeps you on route | coming |
| 41 | Wed 10 Feb | Blue-green and canary releases | a trial dish for a few customers | coming |
| 42 | Thu 11 Feb | Rollbacks done right | an undo button | coming |
| 43 | Fri 12 Feb | Secrets in CI with OIDC | a hotel key card | coming |
| 44 | Sat 13 Feb | Monorepo vs many repos | one big kitchen vs a food court | coming |
| 45 | Sun 14 Feb | Terraform in CI pipelines | building permits | coming |
| 46 | Mon 15 Feb | Policy as code with Kyverno | a society rules board | coming |
| 47 | Tue 16 Feb | Supply-chain security: SBOM and signing | ingredient labels and a sealed pack | coming |
| 48 | Wed 17 Feb | Versioning releases | book editions | coming |
| 49 | Thu 18 Feb | Feature flags | light switches in a house | coming |
| 50 | Fri 19 Feb | Halfway project: a full pipeline end to end | a full wedding, start to finish | coming |
| 51 | Sat 20 Feb | Observability basics | a car dashboard | coming |
| 52 | Sun 21 Feb | Prometheus metrics | a fitness tracker | coming |
| 53 | Mon 22 Feb | Grafana dashboards | a cockpit | coming |
| 54 | Tue 23 Feb | Logs with Loki | CCTV recordings | coming |
| 55 | Wed 24 Feb | Tracing with OpenTelemetry | courier parcel tracking | coming |
| 56 | Thu 25 Feb | Alerts that matter | a smoke alarm vs a toaster beep | coming |
| 57 | Fri 26 Feb | SLOs and error budgets | train punctuality targets | coming |
| 58 | Sat 27 Feb | Incident response | a fire drill | coming |
| 59 | Sun 28 Feb | Blameless postmortems | a cricket match review | coming |
| 60 | Mon 01 Mar | Chaos engineering | a surprise fire drill | coming |
| 61 | Tue 02 Mar | FinOps: reading your cloud bill | an electricity bill | coming |
| 62 | Wed 03 Mar | Capacity planning | wedding catering headcount | coming |
| 63 | Thu 04 Mar | How LLMs work, for engineers | a super-powered autocomplete | coming |
| 64 | Fri 05 Mar | GPUs explained | many cooks vs one master chef | coming |
| 65 | Sat 06 Mar | Run an LLM locally | cooking at home | coming |
| 66 | Sun 07 Mar | vLLM on Kubernetes | a restaurant-chain kitchen | coming |
| 67 | Mon 08 Mar | GPU nodes on EKS | renting a truck for heavy loads | coming |
| 68 | Tue 09 Mar | Model serving and autoscaling | call-centre shifts | coming |
| 69 | Wed 10 Mar | Quantization | packing a suitcase tighter | coming |
| 70 | Thu 11 Mar | RAG explained | an open-book exam | coming |
| 71 | Fri 12 Mar | Vector databases | library index cards | coming |
| 72 | Sat 13 Mar | Deploy a RAG app on Kubernetes | opening a library branch | coming |
| 73 | Sun 14 Mar | LLM gateways and rate limits | a toll booth | coming |
| 74 | Mon 15 Mar | LLM observability: tokens and cost | a taxi meter | coming |
| 75 | Tue 16 Mar | Prompt and model versioning | recipe versions | coming |
| 76 | Wed 17 Mar | Evaluating LLM apps | grading exam papers | coming |
| 77 | Thu 18 Mar | AI agents explained | a personal assistant | coming |
| 78 | Fri 19 Mar | MCP: giving agents tools | a universal travel adapter | coming |
| 79 | Sat 20 Mar | Running agents safely in sandboxes | a child-proof room | coming |
| 80 | Sun 21 Mar | An AI code reviewer in CI | a second chef tasting the dish | coming |
| 81 | Mon 22 Mar | Guardrails and AI security | a bank vault's security | coming |
| 82 | Tue 23 Mar | Fine-tuning vs RAG | training a new employee vs giving a manual | coming |
| 83 | Wed 24 Mar | MLOps pipeline basics | a bakery production line | coming |
| 84 | Thu 25 Mar | Cutting GPU costs | car-pooling | coming |
| 85 | Fri 26 Mar | Project: your own AI platform on EKS | building your own food court | coming |
| 86 | Sat 27 Mar | Platform engineering explained | a mall management office | coming |
| 87 | Sun 28 Mar | Backstage developer portal | a mall directory board | coming |
| 88 | Mon 29 Mar | Golden-path templates | ready-to-cook meal kits | coming |
| 89 | Tue 30 Mar | Crossplane: cloud from Kubernetes | ordering from a menu | coming |
| 90 | Wed 31 Mar | Multi-team clusters | an apartment complex | coming |
| 91 | Thu 01 Apr | Multi-cloud basics | accounts in two banks | coming |
| 92 | Fri 02 Apr | Backups and disaster recovery | a spare key with a neighbour | coming |
| 93 | Sat 03 Apr | Serverless vs containers | a taxi vs your own car | coming |
| 94 | Sun 04 Apr | AI-assisted DevOps workflows | a sous-chef | coming |
| 95 | Mon 05 Apr | A DevOps portfolio that gets noticed | a shop window | coming |
| 96 | Tue 06 Apr | CKA exam plan | preparing for a driving test | coming |
| 97 | Wed 07 Apr | AWS Solutions Architect exam plan | planning a city | coming |
| 98 | Thu 08 Apr | Top Kubernetes questions answered | a quiz show | coming |
| 99 | Fri 09 Apr | QA to DevOps and AI-infra roadmap | switching from cook to head chef | coming |
| 100 | Sat 10 Apr | Day 100: recap and what's next | a graduation day | coming |

## License
MIT: use the code freely, at your own risk and cost. See [LICENSE](LICENSE).

## AI Explained for Engineers (second series, daily 12:30 pm IST from 2 Jan 2027)

Runs alongside the 100 days, in its own order. Code in [`ai-series/`](ai-series).

| # | Date | Topic | Code |
| --- | --- | --- | --- |
| 1 | Sat 2 Jan | [What an LLM really is](https://www.youtube.com/watch?v=NTLI7Z2udxs) | [ai-001](ai-series/ai-001-what-an-llm-is) |
| 2 | Sun 3 Jan | Tokens and context windows | coming |
| 3 | Mon 4 Jan | Prompts that work | coming |
