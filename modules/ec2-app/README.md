# ec2-app module

Creates one EC2 instance (Amazon Linux 2023) with its own security group.
No inbound access, no public IP, IMDSv2 required, encrypted root disk.

## Inputs
- name (required)
- instance_type (t3.micro or t3.small, default t3.micro)

## Outputs
- instance_id
- private_ip