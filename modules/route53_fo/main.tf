############################################
# Primary Record
############################################

resource "aws_route53_record" "primary" {
  zone_id = var.zone_id
  name    = var.domain
  type    = "A"
  set_identifier = "primary"

  failover_routing_policy {
    type = "PRIMARY"
  }

  alias {
    name                   = var.primary_dns
    zone_id                = var.primary_zone_id
    evaluate_target_health = true
  }
}