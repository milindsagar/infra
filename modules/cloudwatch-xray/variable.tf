variable "environment" {
  type = string
}

variable "region" {
  type = string
}

variable "kms_key_id" {
  type    = string
  default = ""
}

variable "log_retention_days" {
  type    = number
  default = 30
}

variable "alarm_sns_topic_arns" {
  type    = list(string)
  default = []
}