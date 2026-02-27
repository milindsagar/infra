############################################
# IAM Role for Lambda
############################################

resource "aws_iam_role" "lambda_role" {
  name = "${var.environment}-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# Basic execution policy
resource "aws_iam_role_policy_attachment" "basic" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# VPC access policy
resource "aws_iam_role_policy_attachment" "vpc_access" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

# X-Ray policy
resource "aws_iam_role_policy_attachment" "xray" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/AWSXRayDaemonWriteAccess"
}

############################################
# Dead Letter Queue (DLQ)
############################################

resource "aws_sqs_queue" "dlq" {
  name                      = "${var.environment}-lambda-dlq"
  message_retention_seconds = 1209600
  kms_master_key_id         = var.kms_key_id != "" ? var.kms_key_id : null
}

############################################
# CloudWatch Log Group
############################################

resource "aws_cloudwatch_log_group" "lambda" {
  name              = "/aws/lambda/${var.function_name}"
  retention_in_days = var.log_retention_days
  kms_key_id        = var.kms_key_id != "" ? var.kms_key_id : null
}

############################################
# Lambda Function
############################################

resource "aws_lambda_function" "this" {
  function_name = "${var.environment}-${var.function_name}"
  role          = aws_iam_role.lambda_role.arn
  handler       = var.handler
  runtime       = var.runtime
  filename      = var.filename
  memory_size   = var.memory_size
  timeout       = var.timeout

  kms_key_arn = var.kms_key_id != "" ? var.kms_key_id : null != "" ? var.kms_key_id : null

  tracing_config {
    mode = "Active"
  }

  vpc_config {
    subnet_ids         = var.private_subnets
    security_group_ids = var.security_group_ids
  }

  dead_letter_config {
    target_arn = aws_sqs_queue.dlq.arn
  }

  environment {
    variables = var.environment_variables
  }

  tags = {
    Environment = var.environment
  }
}

############################################
# Lambda Error Alarm
############################################

resource "aws_cloudwatch_metric_alarm" "lambda_errors" {
  alarm_name          = "${var.environment}-${var.function_name}-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 300
  statistic           = "Sum"
  threshold           = 5

  dimensions = {
    FunctionName = aws_lambda_function.this.function_name
  }

  alarm_actions = var.alarm_sns_topic_arns
}