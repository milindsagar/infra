variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "hsm_subnet_ids" {
  description = "Private subnets dedicated for HSM (minimum 2)"
  type        = list(string)
}

variable "client_security_group_id" {
  description = "Security group of EC2/EKS nodes allowed to connect"
  type        = string
}

variable "hsm_type" {
  description = "CloudHSM instance type"
  type        = string
  default     = "hsm1.medium"
}