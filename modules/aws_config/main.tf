############################################
# AWS Config Recorder
############################################

resource "aws_config_configuration_recorder" "this" {
  name     = "${var.environment}-config"
  role_arn = var.role_arn
}

resource "aws_config_delivery_channel" "this" {
  name           = "${var.environment}-config-channel"
  s3_bucket_name = var.bucket_name
}