variable "environment" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "kms_key_id" {
  type    = string
  default = ""
}

variable "flow_logs_iam_role_arn" {
  type    = string
  default = ""
}

variable "flow_log_retention_days" {
  type    = number
  default = 30
}