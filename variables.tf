variable "environment" {
  type = string
}

variable "region" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "cluster_version" {
  type    = string
  default = "1.29"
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

# helper variables for example root lambda and sqs/api modules
variable "lambda_function_name" {
  type    = string
  default = ""
}
variable "lambda_runtime" {
  type    = string
  default = "nodejs18.x"
}
variable "lambda_handler" {
  type    = string
  default = "index.handler"
}
variable "lambda_filename" {
  type    = string
  default = ""
}

variable "api_name" {
  type    = string
  default = ""
}

variable "sqs_queue_name" {
  type    = string
  default = ""
}

variable "sqs_topic_name" {
  type    = string
  default = ""
}