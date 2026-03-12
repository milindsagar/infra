############################################
# Direct Connect Connection (Optional)
############################################

resource "aws_dx_connection" "this" {
  count           = var.create_dx_connection ? 1 : 0
  name            = "${var.environment}-dx-connection"
  location        = var.dx_location
  bandwidth       = var.bandwidth
  request_macsec  = var.enable_macsec
}

############################################
# Direct Connect Gateway
############################################

resource "aws_dx_gateway" "this" {
  name            = "${var.environment}-dx-gateway"
  amazon_side_asn = var.amazon_side_asn
}

############################################
# Private Virtual Interface (VIF)
############################################

resource "aws_dx_private_virtual_interface" "this" {
  count                = var.create_private_vif ? 1 : 0
  connection_id        = var.create_dx_connection ? aws_dx_connection.this[0].id : var.existing_connection_id
  dx_gateway_id        = aws_dx_gateway.this.id
  name                 = "${var.environment}-private-vif"
  vlan                 = var.vlan
  address_family       = "ipv4"
  bgp_asn              = var.bgp_asn
  amazon_address       = var.amazon_bgp_ip
  customer_address     = var.customer_bgp_ip
}

############################################
# Transit Gateway Association
############################################

resource "aws_dx_gateway_association" "tgw_assoc" {
  dx_gateway_id         = aws_dx_gateway.this.id
  associated_gateway_id = var.transit_gateway_id
}