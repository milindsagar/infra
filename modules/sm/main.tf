############################################
# Secret
############################################

resource "aws_secretsmanager_secret" "this" {
  name       = "${var.environment}-secret"
  kms_key_id = var.kms_key_id

  tags = {
    Environment = var.environment
  }
}