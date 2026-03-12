variable "queue_name" {
  type = string
}

variable "topic_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "kms_key_id" {
  type    = string
  default = ""
}