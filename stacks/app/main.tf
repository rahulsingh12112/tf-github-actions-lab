module "app" {
  source        = "../../modules/ec2-app"
  name          = "02-${each.key}"
  for_each      = local.apps
  instance_type      =      each.value.instance_type
  subnet_id     = sort(data.aws_subnets.default.ids)[0]
}

