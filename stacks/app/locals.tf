locals {
  stack = "02-ec2-using-module"

  common_tags = {
    Project   = var.project
    Stack     = local.stack
    ManagedBy = "terraform"
  }
  apps = {
    web = { instance_type = "t3.micro" }
    api = { instance_type = "t3.micro" }
  }
}