############################################
# VPC Endpoint Service (Provider Side)
############################################

resource "aws_vpc_endpoint_service" "this" {
  count                    = var.create_endpoint_service ? 1 : 0
  acceptance_required      = var.acceptance_required
  network_load_balancer_arns = var.nlb_arns

  tags = {
    Environment = var.environment
  }
}

############################################
# Allowed Principals (Cross Account)
############################################

resource "aws_vpc_endpoint_service_allowed_principal" "this" {
  count                  = var.create_endpoint_service && length(var.allowed_principals) > 0 ? length(var.allowed_principals) : 0
  vpc_endpoint_service_id = aws_vpc_endpoint_service.this[0].id
  principal_arn           = var.allowed_principals[count.index]
}

############################################
# Interface VPC Endpoint (Consumer Side)
############################################

resource "aws_vpc_endpoint" "this" {
  count               = var.create_interface_endpoint ? 1 : 0
  vpc_id              = var.vpc_id
  service_name        = var.service_name
  vpc_endpoint_type   = "Interface"
  subnet_ids          = var.private_subnet_ids
  security_group_ids  = var.security_group_ids
  private_dns_enabled = var.private_dns_enabled

  tags = {
    Environment = var.environment
  }
}