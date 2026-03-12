############################################
# Redis Subnet Group
############################################

resource "aws_elasticache_subnet_group" "this" {
  name       = "${var.environment}-redis-subnet"
  subnet_ids = var.private_subnet_ids
}

############################################
# Redis Replication Group
############################################

resource "aws_elasticache_replication_group" "this" {
  replication_group_id       = "${var.environment}-redis"
  engine                     = "redis"
  node_type                  = var.node_type
  automatic_failover_enabled = true
  multi_az_enabled           = true
  num_node_groups            = 1
  replicas_per_node_group    = 1
  subnet_group_name          = aws_elasticache_subnet_group.this.name
  security_group_ids         = var.security_group_ids
  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  tags = {
    Environment = var.environment
  }
}