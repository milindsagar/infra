############################################
# Transit Gateway
############################################

resource "aws_ec2_transit_gateway" "this" {
  description                     = "${var.environment}-tgw"
  default_route_table_association = "disable"
  default_route_table_propagation = "disable"
  auto_accept_shared_attachments  = "disable"

  tags = {
    Name        = "${var.environment}-tgw"
    Environment = var.environment
  }
}