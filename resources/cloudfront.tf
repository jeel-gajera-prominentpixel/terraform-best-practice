module "cloudfront" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-cloudfront?ref=v1.0.0"

  tags = local.tags

  comment = var.comment

  create_distribution = true
  enabled             = true
  default_root_object = var.default_root_object

  origin = {
    s3_origin = {
      domain_name = local.s3_static_website_hosting_domain
      origin_id   = var.cloudfront_s3_origin_id
    
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "http-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }



    }
  }

  default_cache_behavior = {
    target_origin_id       = var.cloudfront_s3_origin_id
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]

    forwarded_values = {
      query_string = false
      cookies = {
        forward = "none"
      }
    }

    compress    = true
    min_ttl     = 0
    default_ttl = 36
    max_ttl     = 1000
  }
depends_on = [ module.s3_bucket ]
}
