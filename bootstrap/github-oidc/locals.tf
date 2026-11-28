
locals {
  repo = "${var.github_owner}/${var.github_repo}"

  allowed_subjects = [
    "repo:${local.repo}:ref:refs/heads/main",
    "repo:${local.repo}:pull_request",
  ]

  common_tags = {
    Project   = var.github_repo
    Stack     = "bootstrap/github-oidc"
    ManagedBy = "terraform"
  }
}