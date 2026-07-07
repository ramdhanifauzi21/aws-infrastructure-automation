data "aws_ami" "ubuntu_22" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

locals {
  ssh_hardening = <<-EOF
    #!/bin/bash
    sed -i 's/^#*Port 22/Port 6969/' /etc/ssh/sshd_config
    systemctl restart ssh
  EOF
}

# ─────────────────────────────────────────
# EC2 Instance: gateway (public)
# ─────────────────────────────────────────
resource "aws_instance" "gateway" {
  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.gateway_sg.id]
  key_name               = aws_key_pair.main_key.key_name
  user_data              = local.ssh_hardening

  tags = {
    Name = "gateway-server"
  }
}
# Elastic IP: gateweay (server public)
resource "aws_eip" "gateway_eip" {
  instance = aws_instance.gateway.id
  domain   = "vpc"
  tags = {
    Name = "gateway-eip"
  }
}
# ─────────────────────────────────────────
# EC2 Instance: apps (private)
# ─────────────────────────────────────────
resource "aws_instance" "apps" {
  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.apps_sg.id]
  key_name               = aws_key_pair.main_key.key_name
  user_data              = local.ssh_hardening

  tags = {
    Name = "apps-server"
  }
}

# ─────────────────────────────────────────
# EC2 Instance: database (private)
# ─────────────────────────────────────────
resource "aws_instance" "database" {
  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.database_sg.id]
  key_name               = aws_key_pair.main_key.key_name
  user_data              = local.ssh_hardening

  tags = {
    Name = "database-server"
  }
}

# ─────────────────────────────────────────
# EC2 Instance: monitoring (private)
# ─────────────────────────────────────────
resource "aws_instance" "monitoring" {
  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.monitoring_sg.id]
  key_name               = aws_key_pair.main_key.key_name
  user_data              = local.ssh_hardening

  tags = {
    Name = "monitoring-server"
  }
}

# ─────────────────────────────────────────
# EC2 Instance: cicd (private)
# ─────────────────────────────────────────
resource "aws_instance" "cicd" {
  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.cicd_sg.id]
  key_name               = aws_key_pair.main_key.key_name
  user_data              = local.ssh_hardening

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
  }

  tags = {
    Name = "cicd-server"
  }
}

# ─────────────────────────────────────────
# EC2 Instance: k3s-master (private)
# ─────────────────────────────────────────
resource "aws_instance" "master" {
  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.master_sg.id]
  key_name               = aws_key_pair.main_key.key_name
  user_data              = local.ssh_hardening

  tags = {
    Name = "master-server"
  }
}

# ─────────────────────────────────────────
# EC2 Instance: k3s-worker (private)
# ─────────────────────────────────────────
resource "aws_instance" "worker" {
  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.worker_sg.id]
  key_name               = aws_key_pair.main_key.key_name
  user_data              = local.ssh_hardening

  tags = {
    Name = "worker-server"
  }
}