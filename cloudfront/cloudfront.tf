module "cloudfront" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-cloudfront/wrappers?ref=develop"

      enabled             = true
      comment             = var.comment
      default_root_object = "index.html"
      tags                = local.tags

      origin = {
        s3_origin = {
          domain_name = data.aws_s3_bucket.terraform_multi_region_infra_bucket.bucket_domain_name
          origin_id   = var.cloudfront_origin_id
        }
      }

      custom_error_response = [
        {
          error_code            = 404
          response_code         = 404
          response_page_path    = "/index.html"
          error_caching_min_ttl = 0
        },
        {
          error_code            = 403
          response_code         = 403
          response_page_path    = "/index.html"
          error_caching_min_ttl = 0
        }
      ]

      default_cache_behavior = {
        target_origin_id       = var.cloudfront_origin_id
        viewer_protocol_policy = "redirect-to-https"
        allowed_methods        = ["GET", "HEAD"]
        cached_methods         = ["GET", "HEAD"]

        forwarded_values = {
          query_string = false
          cookies = {
            forward = "none"
          }
        }
  }
}
