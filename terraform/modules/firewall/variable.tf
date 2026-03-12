variable "environment" { type = string }

variable "stateful_rules" {
  type        = string
  description = "Suricata compatible rules"
}