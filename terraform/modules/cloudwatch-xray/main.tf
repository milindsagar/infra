############################################
# CloudWatch Log Groups
############################################

resource "aws_cloudwatch_log_group" "eks_control_plane" {
  name              = "/aws/eks/${var.environment}/control-plane"
  retention_in_days = var.log_retention_days
  kms_key_id        = var.kms_key_id != "" ? var.kms_key_id : null

  tags = {
    Environment = var.environment
  }
}

resource "aws_cloudwatch_log_group" "application" {
  name              = "/aws/application/${var.environment}"
  retention_in_days = var.log_retention_days
  kms_key_id        = var.kms_key_id != "" ? var.kms_key_id : null

  tags = {
    Environment = var.environment
  }
}

############################################
# Metric Filter
############################################

resource "aws_cloudwatch_log_metric_filter" "error_filter" {
  name           = "${var.environment}-error-filter"
  log_group_name = aws_cloudwatch_log_group.application.name
  pattern        = "ERROR"

  metric_transformation {
    name      = "ErrorCount"
    namespace = "BankingApp"
    value     = "1"
  }
}

############################################
# Alarm
############################################

resource "aws_cloudwatch_metric_alarm" "error_alarm" {
  alarm_name          = "${var.environment}-high-error-rate"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "ErrorCount"
  namespace           = "BankingApp"
  period              = 300
  statistic           = "Sum"
  threshold           = 10

  treat_missing_data = "notBreaching"

  alarm_actions = var.alarm_sns_topic_arns
}

############################################
# X-Ray Sampling
############################################

resource "aws_xray_sampling_rule" "default" {
  rule_name       = "${var.environment}-default"
  version         = 1
  priority        = 1000
  reservoir_size  = 5
  fixed_rate      = 0.1
  resource_arn    = "*"
  host            = "*"
  http_method     = "*"
  url_path        = "*"
  service_name    = "*"
  service_type    = "*"
}

############################################
# IAM Role for X-Ray
############################################

resource "aws_iam_role" "xray_role" {
  name = "${var.environment}-xray-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = [
          "ec2.amazonaws.com",
          "ecs-tasks.amazonaws.com",
          "lambda.amazonaws.com"
        ]
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "xray_attach" {
  role       = aws_iam_role.xray_role.name
  policy_arn = "arn:aws:iam::aws:policy/AWSXRayDaemonWriteAccess"
}

############################################
# Dashboard
############################################

resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "${var.environment}-banking-dashboard"

  dashboard_body = jsonencode({
    widgets = [{
      type   = "metric",
      x      = 0,
      y      = 0,
      width  = 12,
      height = 6,
      properties = {
        metrics = [
          ["BankingApp", "ErrorCount"]
        ],
        period = 300,
        stat   = "Sum",
        region = var.region,
        title  = "Application Error Count"
      }
    }]
  })
}