############################################
# Network Firewall Rule Group (Stateful)
############################################

resource "aws_networkfirewall_rule_group" "stateful" {
  capacity = 100
  name     = "${var.environment}-stateful-rules"
  type     = "STATEFUL"

  rule_group {
    rules_source {
      rules_string = var.stateful_rules
    }
  }

  tags = {
    Environment = var.environment
  }
}

############################################
# Firewall Policy
############################################

resource "aws_networkfirewall_firewall_policy" "this" {
  name = "${var.environment}-firewall-policy"

  firewall_policy {
    stateless_default_actions          = ["aws:forward_to_sfe"]
    stateless_fragment_default_actions = ["aws:forward_to_sfe"]

    stateful_rule_group_reference {
      resource_arn = aws_networkfirewall_rule_group.stateful.arn
    }
  }

  tags = {
    Environment = var.environment
  }
}