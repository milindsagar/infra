variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "retention_days" {
  type    = number
  default = 30
}

variable "kms_key_id" {
  type    = string
  default = ""
}