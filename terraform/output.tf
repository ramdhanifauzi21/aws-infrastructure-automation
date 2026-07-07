# Public IP — Only Gateway
output "gateway_public_ip" {
  description = "Public IP server gateway"
  value       = aws_eip.gateway_eip.public_ip
}

# Private IP — All server
output "apps_private_ip" {
  description = "Private IP apps server"
  value       = aws_instance.apps.private_ip
}
output "gateway_private_ip" {
  description = "Private IP gateway server"
  value       = aws_instance.gateway.private_ip
}
output "database_private_ip" {
  description = "Private IP database server"
  value       = aws_instance.database.private_ip
}
output "monitoring_private_ip" {
  description = "Private IP monitoring server"
  value       = aws_instance.monitoring.private_ip
}
output "cicd_private_ip" {
  description = "Private IP cicd server"
  value       = aws_instance.cicd.private_ip
}
output "master_private_ip" {
  description = "Private IP master server "
  value       = aws_instance.master.private_ip
}
output "worker_private_ip" {
  description = "Private IP worker server"
  value       = aws_instance.worker.private_ip
}

# Network Info
output "vpc_id" {
  description = "ID VPC"
  value       = aws_vpc.main_vpc.id
}
output "public_subnet_id" {
  description = "ID Public Subnet (gateway)"
  value       = aws_subnet.public_subnet.id
}
output "private_subnet_id" {
  description = "ID Private Subnet (apps, database, monitoring, cicd, master, worker)"
  value       = aws_subnet.private_subnet.id
}