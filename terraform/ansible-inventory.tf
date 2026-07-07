resource "local_file" "ansible_inventory" {
  filename = pathexpand("~/aws/ansible/inventory")

  content = <<-EOT
    [gateway]
    gateway-server ansible_host=${aws_eip.gateway_eip.public_ip} gateway_private_ip=${aws_instance.gateway.private_ip}

    [apps]
    apps-server ansible_host=${aws_instance.apps.private_ip}

    [database]
    database-server ansible_host=${aws_instance.database.private_ip}

    [monitoring]
    monitoring-server ansible_host=${aws_instance.monitoring.private_ip}

    [cicd]
    cicd-server ansible_host=${aws_instance.cicd.private_ip}

    [k3s_master]
    master-server ansible_host=${aws_instance.master.private_ip}

    [k3s_worker]
    worker-server ansible_host=${aws_instance.worker.private_ip}

    [docker_server]
    apps-server
    gateway-server
    database-server
    monitoring-server
    cicd-server

    [k3s_cluster:children]
    k3s_master
    k3s_worker

    [private:children]
    apps
    database
    monitoring
    cicd
    k3s_master
    k3s_worker

    [all:vars]
    ansible_user=finaltask-fauzi
    ansible_port=6969
    ansible_ssh_private_key_file=~/.ssh/id_rsa
    ansible_python_interpreter=/usr/bin/python3
    ansible_ssh_common_args='-o StrictHostKeyChecking=no'

    [private:vars]
    ansible_ssh_common_args='-o StrictHostKeyChecking=no -o ProxyCommand="ssh -W %h:%p -p 6969 -i ~/.ssh/id_rsa finaltask-fauzi@${aws_eip.gateway_eip.public_ip} -o StrictHostKeyChecking=no"'
  EOT
}