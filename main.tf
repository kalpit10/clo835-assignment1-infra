# Get details of default VPC
data "aws_vpc" "default" {
  default = true
}

# Look up subnets in that default VPC
data "aws_subnets" "default_vpc_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# ECR repository for web app
resource "aws_ecr_repository" "webapp" {
  name                 = "clo835-a1-webapp"
  image_tag_mutability = "MUTABLE"
  force_delete         = true
}

# ECR repository for mysql
resource "aws_ecr_repository" "mysql" {
  name                 = "clo835-a1-mysql"
  image_tag_mutability = "MUTABLE"
  force_delete         = true
}

# Find latest Amazon Linux 2023 AMI
data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["137112412989"] # Amazon official account
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# EC2 instance
resource "aws_instance" "host" {
  ami                         = data.aws_ami.al2023.id
  instance_type               = var.instance_type
  subnet_id                   = data.aws_subnets.default_vpc_subnets.ids[0]
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOT
#!/bin/bash
set -euxo pipefail
dnf -y update
dnf -y install docker
systemctl enable --now docker
usermod -aG docker ec2-user
echo 'docker --version' >> /home/ec2-user/.bashrc
EOT


  tags = {
    Name = "clo835-a1-ec2"
  }
}
