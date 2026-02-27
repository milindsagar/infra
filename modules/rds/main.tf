############################################
# RDS Subnet Group
############################################

resource "aws_db_subnet_group" "this" {
  name       = "${var.environment}-rds-subnet-group"
  subnet_ids = var.private_subnet_ids
}

############################################
# RDS Instance
############################################

resource "aws_db_instance" "this" {
  identifier              = "${var.environment}-postgres"
  engine                  = "postgres"
  engine_version          = "15"
  instance_class          = var.instance_class
  allocated_storage       = 200
  multi_az                = true
  storage_encrypted       = true
  kms_key_id              = var.kms_key_id
  username                = var.username
  password                = var.password
  backup_retention_period = 7
  deletion_protection     = true
  publicly_accessible     = false
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = var.security_group_ids

  tags = {
    Environment = var.environment
  }
}