variable "environment" { type = string }
variable "api_name" { type = string }

variable "integration_type" {
  type    = string
  default = "AWS_PROXY"
}

variable "integration_uri" {
  type = string
}

variable "lambda_function_name" {
  type    = string
  default = ""
}

variable "route_key" {
  type    = string
  default = "ANY /"
}

variable "kms_key_id" {
  type    = string
  default = ""
}

variable "log_retention_days" {
  type    = number
  default = 30
}

variable "throttle_burst_limit" {
  type    = number
  default = 100
}

variable "throttle_rate_limit" {
  type    = number
  default = 50
}

variable "enable_custom_domain" {
  type    = bool
  default = false
}

variable "domain_name" {
  type    = string
  default = ""
}

variable "acm_certificate_arn" {
  type    = string
  default = ""
}

variable "mtls_truststore_s3_uri" {
  type    = string
  default = ""
}

variable "cors_allow_origins" {
  type    = list(string)
  default = ["*"]
}