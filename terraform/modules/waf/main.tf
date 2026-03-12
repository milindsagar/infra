############################################
# WAF Web ACL
############################################

resource "aws_wafv2_web_acl" "this" {
  name        = "${var.environment}-web-acl"
  description = "WAF for ${var.environment}"
  scope       = var.scope   # REGIONAL (ALB/APIGW) or CLOUDFRONT

  default_action {
    allow {}
  }

  ##########################################
  # AWS Managed OWASP Rule Set
  ##########################################

  rule {
    name     = "AWS-AWSManagedRulesCommonRuleSet"
    priority = 1

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CommonRuleSet"
      sampled_requests_enabled   = true
    }
  }

  ##########################################
  # Rate Limiting Rule
  ##########################################

  rule {
    name     = "RateLimitRule"
    priority = 2

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = var.rate_limit
        aggregate_key_type = "IP"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "RateLimitRule"
      sampled_requests_enabled   = true
    }
  }

  ##########################################
  # IP Allow List (Optional)
  ##########################################

  dynamic "rule" {
    for_each = var.enable_ip_allowlist ? [1] : []
    content {
      name     = "AllowListedIPs"
      priority = 3

      action {
        allow {}
      }

      statement {
        ip_set_reference_statement {
          arn = aws_wafv2_ip_set.allowlist[0].arn
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "AllowListedIPs"
        sampled_requests_enabled   = true
      }
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "${var.environment}-web-acl"
    sampled_requests_enabled   = true
  }
}

############################################
# Optional IP Set
############################################

resource "aws_wafv2_ip_set" "allowlist" {
  count              = var.enable_ip_allowlist ? 1 : 0
  name               = "${var.environment}-allowlist"
  scope              = var.scope
  ip_address_version = "IPV4"
  addresses          = var.allowed_ips
}

############################################
# Association (ALB or API Gateway)
############################################

resource "aws_wafv2_web_acl_association" "this" {
  resource_arn = var.resource_arn
  web_acl_arn  = aws_wafv2_web_acl.this.arn
}