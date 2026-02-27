variable "environment" {
  type = string
}

variable "region" {
  type = string
}

variable "enable_logging" {
  type    = bool
  default = true
}

variable "log_retention_days" {
  type    = number
  default = 90
}

variable "kms_key_id" {
  type    = string
  default = ""
}

variable "enable_pci" {
  type    = bool
  default = false
}

variable "sns_topic_arn" {
  type    = string
  default = ""
}