variable "environment" { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "node_type" { type = string }
variable "security_group_ids" { type = list(string) }