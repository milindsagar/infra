variable "environment" {
  type = string
}

variable "create_endpoint_service" {
  description = "Create VPC Endpoint Service (provider side)"
  type        = bool
  default     = false
}

variable "acceptance_required" {
  description = "Whether acceptance is required for endpoint service"
  type        = bool
  default     = true
}

variable "nlb_arns" {
  description = "ARNs of Network Load Balancers for endpoint service"
  type        = list(string)
  default     = []
}

variable "allowed_principals" {
  description = "List of principal ARNs allowed to access endpoint service"
  type        = list(string)
  default     = []
}

variable "create_interface_endpoint" {
  description = "Create VPC Interface Endpoint (consumer side)"
  type        = bool
  default     = false
}

variable "vpc_id" {
  description = "VPC ID for interface endpoint"
  type        = string
  default     = ""
}

variable "service_name" {
  description = "Service name for interface endpoint"
  type        = string
  default     = ""
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for interface endpoint"
  type        = list(string)
  default     = []
}

variable "security_group_ids" {
  description = "Security group IDs for interface endpoint"
  type        = list(string)
  default     = []
}

variable "private_dns_enabled" {
  description = "Enable private DNS for interface endpoint"
  type        = bool
  default     = true
}