resource "aws_instance" "server" {
  #checkov:skip=CKV2_AWS_41:Isolated lab instance with no AWS API access, so no IAM role is needed
  ami           = data.aws_ssm_parameter.al2023.value
  instance_type = var.instance_type
  monitoring    = true
  ebs_optimized = true

  subnet_id                   = sort(data.aws_subnets.default.ids)[0]
  associate_public_ip_address = false

  vpc_security_group_ids = [
    aws_security_group.server.id
  ]

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    volume_size           = 10
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name = var.instance_name
  }
}