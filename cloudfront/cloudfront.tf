module "cloudfront" {
  count = var.is_primary ? 1 : 0
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-cloudfront-wrapper?ref=develop"

      enabled             = var.enabled
      comment             = var.comment
      default_root_object = var.default_root_object
      is_ipv6_enabled     = var.is_ipv6_enabled

        origin_access_control = {
          data.terraform_multi_region_infra_bucket.id = {
            description      = "Origin Access Control for ${data.terraform_multi_region_infra_bucket.id} S3 bucket"
            origin_type      = "s3"
            signing_behavior = "always"
            signing_protocol = "sigv4"
          }
          data.cfn_bucket.id = {
            description      = "Origin Access Control for ${data.cfn_bucket.id} S3 bucket"
            origin_type      = "s3"
            signing_behavior = "always"
            signing_protocol = "sigv4"
          }
        }

      origin = {
        data.terraform_multi_region_infra_bucket.id = {
          domain_name = data.aws_s3_bucket.terraform_multi_region_infra_bucket.bucket_domain_name
          origin_id   = var.cloudfront_origin_id
          origin_access_control_key = "${data.terraform_multi_region_infra_bucket.id}"
          origin_path = "/Frontend/dist/index"
        }
        data.cfn_bucket.id = {
          domain_name = data.aws_s3_bucket.cfn_bucket.bucket_domain_name
          origin_id   = var.cloudfront_origin_id
          origin_access_control_key = "${data.cfn_bucket.id}"
        }
      }

      custom_error_response = [
        {
          error_code            = 403
          response_code         = 403
          response_page_path    = "/index.html"
          error_caching_min_ttl = 10
        },
        {
          error_code            = 404
          response_code         = 404
          response_page_path    = "/index.html"
          error_caching_min_ttl = 10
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

      tags                = local.tags
}
