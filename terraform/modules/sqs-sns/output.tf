output "sqs_queue_arn" {
  value = aws_sqs_queue.this.arn
}

output "sns_topic_arn" {
  value = aws_sns_topic.this.arn
}