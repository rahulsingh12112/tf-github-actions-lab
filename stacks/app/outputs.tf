output "instance_ids" {
  value = { for k, m in module.app : k => m.instance_id }
}

output "private_ips" {
  value = { for k, m in module.app : k => m.private_ip }
}