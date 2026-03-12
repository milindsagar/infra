output "securityhub_account_id" {
  value = aws_securityhub_account.this.id
}

output "aws_foundational_standard" {
  value = aws_securityhub_standards_subscription.aws_foundational.standards_arn
}

output "cis_standard" {
  value = aws_securityhub_standards_subscription.cis.standards_arn
}

output "critical_insight_id" {
  value = aws_securityhub_insight.critical_findings.id
}