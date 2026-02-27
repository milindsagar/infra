variable "environment" {
  type = string
}

############################################
# DX Connection
############################################

variable "create_dx_connection" {
  type    = bool
  default = false
}

variable "dx_location" {
  type    = string
  default = ""
}

variable "bandwidth" {
  description = "1Gbps, 10Gbps"
  type        = string
  default     = "1Gbps"
}

variable "enable_macsec" {
  type    = bool
  default = false
}

variable "existing_connection_id" {
  description = "Use if connection already exists"
  type        = string
  default     = ""
}

############################################
# Private VIF
############################################

variable "create_private_vif" {
  type    = bool
  default = true
}

variable "vlan" {
  type = number
}

variable "bgp_asn" {
  type = number
}

variable "amazon_bgp_ip" {
  type = string
}

variable "customer_bgp_ip" {
  type = string
}

############################################
# DX Gateway
############################################

variable "amazon_side_asn" {
  type    = number
  default = 64512
}

variable "transit_gateway_id" {
  type = string
}