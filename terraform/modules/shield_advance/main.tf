############################################
# Shield Protection
############################################

resource "aws_shield_protection" "this" {
  name         = "${var.environment}-shield"
  resource_arn = var.resource_arn
}