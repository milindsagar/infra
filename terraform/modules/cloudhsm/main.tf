############################################
# Security Group for CloudHSM
############################################

resource "aws_security_group" "cloudhsm" {
  name        = "${var.environment}-cloudhsm-sg"
  description = "Security group for CloudHSM cluster"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "${var.environment}-cloudhsm-sg"
    Environment = var.environment
  }
}

# Allow client access (EKS/ECS EC2 only)
resource "aws_security_group_rule" "ingress_client" {
  type                     = "ingress"
  from_port                = 2223
  to_port                  = 2225
  protocol                 = "tcp"
  source_security_group_id = var.client_security_group_id
  security_group_id        = aws_security_group.cloudhsm.id
}

# Outbound inside VPC only
resource "aws_security_group_rule" "egress_vpc" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = [var.vpc_cidr]
  security_group_id = aws_security_group.cloudhsm.id
}

############################################
# CloudHSM Cluster
############################################

resource "aws_cloudhsm_v2_cluster" "this" {
  hsm_type           = var.hsm_type
  subnet_ids         = var.hsm_subnet_ids
  security_group_id  = aws_security_group.cloudhsm.id

  tags = {
    Environment = var.environment
  }
}

############################################
# HSM Instances (Multi-AZ)
############################################

resource "aws_cloudhsm_v2_hsm" "this" {
  count      = length(var.hsm_subnet_ids)
  cluster_id = aws_cloudhsm_v2_cluster.this.cluster_id
  subnet_id  = var.hsm_subnet_ids[count.index]
}