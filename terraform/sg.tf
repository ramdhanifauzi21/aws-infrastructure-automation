# ════════════════════════════════════════
# BASE SECURITY GROUPS
# ════════════════════════════════════════
resource "aws_security_group" "apps_sg" {
  name        = "apps-sg"
  description = "Security group apps server (private)"
  vpc_id      = aws_vpc.main_vpc.id
  tags        = { Name = "apps-sg" }
}

resource "aws_security_group" "gateway_sg" {
  name        = "gateway-sg"
  description = "Security group  gateway server (public)"
  vpc_id      = aws_vpc.main_vpc.id
  tags        = { Name = "gateway-sg" }
}

resource "aws_security_group" "database_sg" {
  name        = "database-sg"
  description = "Security group database server (private)"
  vpc_id      = aws_vpc.main_vpc.id
  tags        = { Name = "database-sg" }
}

resource "aws_security_group" "monitoring_sg" {
  name        = "monitoring-sg"
  description = "Security group untuk monitoring server (private)"
  vpc_id      = aws_vpc.main_vpc.id
  tags        = { Name = "monitoring-sg" }
}

resource "aws_security_group" "cicd_sg" {
  name        = "cicd-sg"
  description = "Security group cicd server (private)"
  vpc_id      = aws_vpc.main_vpc.id
  tags        = { Name = "cicd-sg" }
}

resource "aws_security_group" "master_sg" {
  name        = "k3s-control-sg"
  description = "Security group master (private)"
  vpc_id      = aws_vpc.main_vpc.id
  tags        = { Name = "master-sg" }
}

resource "aws_security_group" "worker_sg" {
  name        = "worker-sg"
  description = "Security group worker node (private)"
  vpc_id      = aws_vpc.main_vpc.id
  tags        = { Name = "worker-sg" }
}

# ════════════════════════════════════════
# EGRESS - allow all outbound
# ════════════════════════════════════════
resource "aws_security_group_rule" "apps_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "gateway_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.gateway_sg.id
}

resource "aws_security_group_rule" "database_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.database_sg.id
}

resource "aws_security_group_rule" "monitoring_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.monitoring_sg.id
}

resource "aws_security_group_rule" "cicd_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.cicd_sg.id
}

resource "aws_security_group_rule" "master_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.master_sg.id
}

resource "aws_security_group_rule" "worker_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.worker_sg.id
}

# ════════════════════════════════════════
# INGRESS - apps (private)
# ════════════════════════════════════════
resource "aws_security_group_rule" "apps_ingress_ssh22_from_gateway" {
  type                     = "ingress"
  description              = "SSH port 22 Apps Server"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_ssh_from_gateway" {
  type                     = "ingress"
  description              = "SSH custom port - from gateway"
  from_port                = 6969
  to_port                  = 6969
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_frontend" {
  type                     = "ingress"
  description              = "Frontend staging - From the gateway"
  from_port                = 3000
  to_port                  = 3000
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_backend" {
  type                     = "ingress"
  description              = "Backend staging - from the gateway"
  from_port                = 5000
  to_port                  = 5000
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_registry" {
  type                     = "ingress"
  description              = "Docker Registry - from the gateway"
  from_port                = 5050
  to_port                  = 5050
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_registry_from_master" {
  type                     = "ingress"
  description              = "Docker Registry - pull image from the master"
  from_port                = 5050
  to_port                  = 5050
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.master_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_registry_from_worker" {
  type                     = "ingress"
  description              = "Docker Registry - pull image dari worker"
  from_port                = 5050
  to_port                  = 5050
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.worker_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_node_exporter" {
  type                     = "ingress"
  description              = "Node Exporter - cuma dari monitoring server"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "apps_ingress_cadvisor_from_monitoring" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

# ════════════════════════════════════════
# INGRESS - gateway (public, entry point)
# ════════════════════════════════════════
resource "aws_security_group_rule" "gateway_ingress_ssh22" {
  type              = "ingress"
  description       = "SSH port 22"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.gateway_sg.id
}

resource "aws_security_group_rule" "gateway_ingress_ssh6969" {
  type              = "ingress"
  description       = "SSH custom port"
  from_port         = 6969
  to_port           = 6969
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.gateway_sg.id
}

resource "aws_security_group_rule" "gateway_ingress_http" {
  type              = "ingress"
  description       = "HTTP"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.gateway_sg.id
}

resource "aws_security_group_rule" "gateway_ingress_https" {
  type              = "ingress"
  description       = "HTTPS"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.gateway_sg.id
}

resource "aws_security_group_rule" "gateway_ingress_node_exporter" {
  type                     = "ingress"
  description              = "Node Exporter - cuma dari monitoring server"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.gateway_sg.id
}

# ════════════════════════════════════════
# INGRESS - database (private)
# ════════════════════════════════════════
resource "aws_security_group_rule" "database_ingress_ssh22_from_gateway" {
  type                     = "ingress"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.database_sg.id
}

resource "aws_security_group_rule" "database_ingress_ssh_from_gateway" {
  type                     = "ingress"
  description              = "SSH - jump from the gateway"
  from_port                = 6969
  to_port                  = 6969
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.database_sg.id
}

resource "aws_security_group_rule" "database_ingress_postgres" {
  type                     = "ingress"
  description              = "PostgreSQL"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.apps_sg.id
  security_group_id        = aws_security_group.database_sg.id
}

resource "aws_security_group_rule" "database_ingress_node_exporter" {
  type                     = "ingress"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.database_sg.id
}

resource "aws_security_group_rule" "database_ingress_cadvisor_from_monitoring" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.database_sg.id
}

resource "aws_security_group_rule" "database_ingress_postgres_from_cicd" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.cicd_sg.id
  security_group_id        = aws_security_group.database_sg.id
}

# ════════════════════════════════════════
# INGRESS - monitoring (private)
# ════════════════════════════════════════
resource "aws_security_group_rule" "monitoring_ingress_ssh22_from_gateway" {
  type                     = "ingress"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.monitoring_sg.id
}

resource "aws_security_group_rule" "monitoring_ingress_ssh_from_gateway" {
  type                     = "ingress"
  from_port                = 6969
  to_port                  = 6969
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.monitoring_sg.id
}

resource "aws_security_group_rule" "monitoring_ingress_grafana" {
  type                     = "ingress"
  description              = "Grafana - via gateway reverse proxy"
  from_port                = 3000
  to_port                  = 3000
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.monitoring_sg.id
}

resource "aws_security_group_rule" "monitoring_ingress_prometheus" {
  type                     = "ingress"
  from_port                = 9090
  to_port                  = 9090
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.monitoring_sg.id
}

resource "aws_security_group_rule" "monitoring_ingress_cadvisor" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.monitoring_sg.id
}

resource "aws_security_group_rule" "monitoring_ingress_node_exporter" {
  type                     = "ingress"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.monitoring_sg.id
}

resource "aws_security_group_rule" "monitoring_ingress_node_exporter_from_gateway" {
  type                     = "ingress"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.monitoring_sg.id
}

# ════════════════════════════════════════
# INGRESS - cicd (private)
# ════════════════════════════════════════
resource "aws_security_group_rule" "cicd_ingress_ssh22_from_gateway" {
  type                     = "ingress"
  description              = "SSH port 22 (temporary)"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.cicd_sg.id
}

resource "aws_security_group_rule" "cicd_ingress_ssh_from_gateway" {
  type                     = "ingress"
  description              = "SSH custom port - from gateway"
  from_port                = 6969
  to_port                  = 6969
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.cicd_sg.id
}

resource "aws_security_group_rule" "cicd_ingress_sonarqube" {
  type                     = "ingress"
  description              = "SonarQube web - from gateway"
  from_port                = 9000
  to_port                  = 9000
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.cicd_sg.id
}

resource "aws_security_group_rule" "apps_ingress_ssh_from_cicd" {
  type                     = "ingress"
  from_port                = 6969
  to_port                  = 6969
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.cicd_sg.id
  security_group_id        = aws_security_group.apps_sg.id
}

resource "aws_security_group_rule" "cicd_ingress_node_exporter" {
  type                     = "ingress"
  description              = "Node Exporter - from monitoring server"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.cicd_sg.id
}

resource "aws_security_group_rule" "cicd_ingress_cadvisor_from_monitoring" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.cicd_sg.id
}

# ════════════════════════════════════════
# INGRESS - master / k3s-control (private)
# ════════════════════════════════════════
resource "aws_security_group_rule" "master_ingress_ssh22_from_gateway" {
  type                     = "ingress"
  description              = "SSH port 22 (temporary)"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.master_sg.id
}

resource "aws_security_group_rule" "master_ingress_ssh_from_gateway" {
  type                     = "ingress"
  description              = "SSH custom port - from gateway"
  from_port                = 6969
  to_port                  = 6969
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.master_sg.id
}

resource "aws_security_group_rule" "master_ingress_api" {
  type                     = "ingress"
  description              = "Kubernetes API - from worker"
  from_port                = 6443
  to_port                  = 6443
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.worker_sg.id
  security_group_id        = aws_security_group.master_sg.id
}

resource "aws_security_group_rule" "master_ingress_vxlan" {
  type                     = "ingress"
  description              = "Flannel VXLAN from worker"
  from_port                = 8472
  to_port                  = 8472
  protocol                 = "udp"
  source_security_group_id = aws_security_group.worker_sg.id
  security_group_id        = aws_security_group.master_sg.id
}

resource "aws_security_group_rule" "master_ingress_node_exporter" {
  type                     = "ingress"
  description              = "Node Exporter - from monitoring server"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.master_sg.id
}

# ════════════════════════════════════════
# INGRESS - worker (private)
# ════════════════════════════════════════
resource "aws_security_group_rule" "worker_ingress_ssh22_from_gateway" {
  type                     = "ingress"
  description              = "SSH port 22 (temporary)"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.worker_sg.id
}

resource "aws_security_group_rule" "worker_ingress_ssh_from_gateway" {
  type                     = "ingress"
  description              = "SSH custom port - from gateway"
  from_port                = 6969
  to_port                  = 6969
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.worker_sg.id
}

resource "aws_security_group_rule" "worker_ingress_kubelet" {
  type                     = "ingress"
  description              = "Kubelet API - from master"
  from_port                = 10250
  to_port                  = 10250
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.master_sg.id
  security_group_id        = aws_security_group.worker_sg.id
}

resource "aws_security_group_rule" "worker_ingress_vxlan" {
  type                     = "ingress"
  description              = "Flannel VXLAN from master"
  from_port                = 8472
  to_port                  = 8472
  protocol                 = "udp"
  source_security_group_id = aws_security_group.master_sg.id
  security_group_id        = aws_security_group.worker_sg.id
}

resource "aws_security_group_rule" "worker_ingress_node_exporter" {
  type                     = "ingress"
  description              = "Node Exporter - from monitoring server"
  from_port                = 9100
  to_port                  = 9100
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.monitoring_sg.id
  security_group_id        = aws_security_group.worker_sg.id
}

resource "aws_security_group_rule" "worker_ingress_nodeport" {
  type                     = "ingress"
  description              = "NodePort - production traffic from gateway"
  from_port                = 30000
  to_port                  = 32767
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.gateway_sg.id
  security_group_id        = aws_security_group.worker_sg.id
}