variable "environment" { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "instance_class" { type = string }
variable "kms_key_id" { type = string }
variable "username" { type = string }
variable "password" { type = string sensitive = true }
variable "security_group_ids" { type = list(string) }