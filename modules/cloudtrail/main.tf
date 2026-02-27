############################################
# CloudTrail
############################################

resource "aws_cloudtrail" "this" {
  name                          = "${var.environment}-trail"
  s3_bucket_name                = var.bucket_name
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_logging                = true

  tags = {
    Environment = var.environment
  }
}