############################################
# GuardDuty Detector
############################################

resource "aws_guardduty_detector" "this" {
  enable = true

  tags = {
    Environment = var.environment
  }
}