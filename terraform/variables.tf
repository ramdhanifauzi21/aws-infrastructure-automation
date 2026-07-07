# Region & Network
variable "aws_region" {
  description = "Region AWS Singapore"
  type        = string
  default     = "ap-southeast-1"
}

# Instance
variable "instance_type" {
  description = "type EC2 instance (2 vCPU / 2GB RAM)"
  type        = string
  default     = "t3.small"
}
variable "root_volume_size" {
  description = "root size volume GB"
  type        = number
  default     = 20
}

# SSH
variable "public_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
