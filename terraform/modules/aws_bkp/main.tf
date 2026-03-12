############################################
# Backup Vault
############################################

resource "aws_backup_vault" "this" {
  name        = "${var.environment}-vault"
  kms_key_arn = var.kms_key_arn

  tags = {
    Environment = var.environment
  }
}

############################################
# Backup Plan
############################################

resource "aws_backup_plan" "this" {
  name = "${var.environment}-backup-plan"

  rule {
    rule_name         = "daily-backup"
    target_vault_name = aws_backup_vault.this.name
    schedule          = "cron(0 5 * * ? *)"
  }

  tags = {
    Environment = var.environment
  }
}