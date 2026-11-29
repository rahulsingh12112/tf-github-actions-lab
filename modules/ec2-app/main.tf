resource "aws_security_group" "this" {
  name        = "${var.name}-sg"
  description = "${var.name}: no inbound access"
  vpc_id      = data.aws_subnet.this.vpc_id

  tags = {
    Name = "${var.name}-sg"
  }
}

resource "aws_vpc_security_group_egress_rule" "all_out" {
  security_group_id = aws_security_group.this.id
  description       = "Allow all outbound traffic"
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}


resource "aws_instance" "this" {
  #checkov:skip=CKV_AWS_126:Detailed monitoring costs extra; not needed for this lab
  #checkov:skip=CKV_AWS_135:t3 instances are EBS-optimized by default
  #checkov:skip=CKV2_AWS_41:No AWS access needed yet; instance profile is added in the SSM lab
  ami                         = data.aws_ssm_parameter.al2023.value
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.this.id]
  associate_public_ip_address = false
  subnet_id                   = var.subnet_id
  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }

  tags = {
    Name  = var.name
    Team  = "devops"
    Owner = "rahul"
  }

}