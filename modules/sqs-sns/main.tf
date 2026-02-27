resource "aws_sqs_queue" "this" {
  name                      = var.queue_name
  message_retention_seconds = 345600
  visibility_timeout_seconds = 30

  kms_master_key_id = var.kms_key_id != "" ? var.kms_key_id : null

  tags = {
    Environment = var.environment
  }
}

resource "aws_sns_topic" "this" {
  name              = var.topic_name
  kms_master_key_id = var.kms_key_id != "" ? var.kms_key_id : null

  tags = {
    Environment = var.environment
  }
}

resource "aws_sns_topic_subscription" "sqs_sub" {
  topic_arn = aws_sns_topic.this.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.this.arn
}

resource "aws_sqs_queue_policy" "allow_sns" {
  queue_url = aws_sqs_queue.this.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = "*"
        Action = "sqs:SendMessage"
        Resource = aws_sqs_queue.this.arn
        Condition = {
          ArnEquals = {
            "aws:SourceArn" = aws_sns_topic.this.arn
          }
        }
      }
    ]
  })
}