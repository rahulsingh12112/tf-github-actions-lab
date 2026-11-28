terraform {
  backend "s3" {
    bucket       = "tfstate-208707054038-us-east-1-labs-v2"
    key          = "tf-github-actions-lab/bootstrap/github-oidc/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}