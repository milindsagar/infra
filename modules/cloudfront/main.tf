############################################
# CloudFront Distribution
############################################

resource "aws_cloudfront_distribution" "this" {
  enabled = true

  origin {
    domain_name = var.origin_domain
    origin_id   = "origin1"
  }

  default_cache_behavior {
    target_origin_id       = "origin1"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET","HEAD","OPTIONS"]
    cached_methods         = ["GET","HEAD"]
  }

  viewer_certificate {
    acm_certificate_arn = var.acm_certificate_arn
    ssl_support_method  = "sni-only"
  }

  tags = {
    Environment = var.environment
  }
}