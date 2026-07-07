# Key Pair
resource "aws_key_pair" "main_key" {
  key_name   = "main-key"
  public_key = file(var.public_key_path)

  tags = {
    Name = "main-key"
  }
}

resource "local_file" "ssh_config" {
  filename        = pathexpand("~/.ssh/config")
  file_permission = "0600"

  content = <<-EOT
    Host gateway
      HostName ${aws_eip.gateway_eip.public_ip}
      User finaltask-fauzi
      Port 6969
      IdentityFile ~/.ssh/id_rsa
      StrictHostKeyChecking no

    Host apps
      HostName ${aws_instance.apps.private_ip}
      User finaltask-fauzi
      Port 6969
      IdentityFile ~/.ssh/id_rsa
      ProxyJump gateway
      StrictHostKeyChecking no

    Host database
      HostName ${aws_instance.database.private_ip}
      User finaltask-fauzi
      Port 6969
      IdentityFile ~/.ssh/id_rsa
      ProxyJump gateway
      StrictHostKeyChecking no

    Host monitoring
      HostName ${aws_instance.monitoring.private_ip}
      User finaltask-fauzi
      Port 6969
      IdentityFile ~/.ssh/id_rsa
      ProxyJump gateway
      StrictHostKeyChecking no

    Host cicd
      HostName ${aws_instance.cicd.private_ip}
      User finaltask-fauzi
      Port 6969
      IdentityFile ~/.ssh/id_rsa
      ProxyJump gateway
      StrictHostKeyChecking no

    Host master
      HostName ${aws_instance.master.private_ip}
      User finaltask-fauzi
      Port 6969
      IdentityFile ~/.ssh/id_rsa
      ProxyJump gateway
      StrictHostKeyChecking no

    Host worker
      HostName ${aws_instance.worker.private_ip}
      User finaltask-fauzi
      Port 6969
      IdentityFile ~/.ssh/id_rsa
      ProxyJump gateway
      StrictHostKeyChecking no
  EOT
}