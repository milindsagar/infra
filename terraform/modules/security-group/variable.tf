variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "alb_sg_id" {
  type    = string
  default = null
}

variable "db_port" {
  type    = number
  default = 5432
}

variable "allowed_cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}