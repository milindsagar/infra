############################################
# Enable Security Hub
############################################

resource "aws_securityhub_account" "this" {
  enable_default_standards = false
}

############################################
# AWS Foundational Security Standard
############################################

resource "aws_securityhub_standards_subscription" "aws_foundational" {
  standards_arn = "arn:aws:securityhub:${var.region}::standards/aws-foundational-security-best-practices/v/1.0.0"
}

############################################
# CIS Benchmark Standard
############################################

resource "aws_securityhub_standards_subscription" "cis" {
  standards_arn = "arn:aws:securityhub:${var.region}::standards/cis-aws-foundations-benchmark/v/1.2.0"
}

############################################
# PCI DSS (Optional)
############################################

resource "aws_securityhub_standards_subscription" "pci" {
  count         = var.enable_pci ? 1 : 0
  standards_arn = "arn:aws:securityhub:${var.region}::standards/pci-dss/v/3.2.1"
}

############################################
# CloudWatch Log Group for Findings
############################################

resource "aws_cloudwatch_log_group" "securityhub" {
  count             = var.enable_logging ? 1 : 0
  name              = "/aws/securityhub/${var.environment}"
  retention_in_days = var.log_retention_days
  kms_key_id        = var.kms_key_id != "" ? var.kms_key_id : null

  tags = {
    Environment = var.environment
  }
}

############################################
# EventBridge Rule for High Severity Findings
############################################

resource "aws_cloudwatch_event_rule" "high_severity" {
  name        = "${var.environment}-securityhub-high"
  description = "Capture HIGH/CRITICAL findings"

  event_pattern = jsonencode({
    source = ["aws.securityhub"]
    detail = {
      findings = {
        Severity = {
          Label = ["HIGH", "CRITICAL"]
        }
      }
    }
  })
}

############################################
# Optional SNS Notification
############################################

resource "aws_cloudwatch_event_target" "sns_target" {
  count     = var.sns_topic_arn != "" ? 1 : 0
  rule      = aws_cloudwatch_event_rule.high_severity.name
  target_id = "SendToSNS"
  arn       = var.sns_topic_arn
}

############################################
# Custom Insight (Critical Findings)
############################################

resource "aws_securityhub_insight" "critical_findings" {
  name               = "${var.environment}-critical-findings"
  group_by_attribute = "ResourceType"

  filters {
    severity_label {
      comparison = "EQUALS"
      value      = "CRITICAL"
    }
  }
}