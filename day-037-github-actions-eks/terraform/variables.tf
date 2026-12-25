variable "region" {
  description = "AWS region (Mumbai by default)"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  type    = string
  default = "infrawings-demo"
}

variable "github_repo" {
  description = "Your GitHub repository as OWNER/REPO, e.g. myname/hello-app"
  type        = string
}

variable "github_subject" {
  description = <<-EOT
    The OIDC 'sub' claim allowed to assume the deploy role.
    Classic format: repo:OWNER/REPO:ref:refs/heads/main
    Repositories created after mid-2026 may use GitHub's immutable subject format;
    copy the exact value from GitHub's OIDC docs if login fails.
  EOT
  type    = string
  default = ""
}
