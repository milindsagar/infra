variable "environment" {
  type = string
}

variable "scope" {
  description = "REGIONAL or CLOUDFRONT"
  type        = string
  default     = "REGIONAL"
}

variable "resource_arn" {
  description = "ARN of ALB or API Gateway"
  type        = string
}

variable "rate_limit" {
  description = "Max requests per 5 minutes per IP"
  type        = number
  default     = 2000
}

variable "enable_ip_allowlist" {
  type    = bool
  default = false
}

variable "allowed_ips" {
  type    = list(string)
  default = []
}