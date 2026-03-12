output "log_group_application" {
  value = aws_cloudwatch_log_group.application.name
}

output "xray_role_arn" {
  value = aws_iam_role.xray_role.arn
}

output "dashboard_name" {
  value = aws_cloudwatch_dashboard.main.dashboard_name
}