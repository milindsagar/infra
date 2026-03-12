variable "environment" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "cluster_version" {
  type    = string
  default = "1.29"
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "oidc_thumbprint" {
  type    = string
  default = ""
}

variable "kms_key_id" {
  type    = string
  default = ""
}

variable "flow_logs_iam_role_arn" {
  type    = string
  default = ""
}