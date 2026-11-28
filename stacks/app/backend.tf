terraform {
  backend "s3" {
    bucket       = "tfstate-208707054038-us-east-1-labs-v2"
    key          = "02-ec2-using-module/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}