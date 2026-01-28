module "cloudfront" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-cloudfront/wrappers?ref=develop"

  items = {
    main = {
      enabled             = true
      comment             = var.comment
      default_root_object = "index.html"
      tags                = local.tags

      origin = {
        s3_origin = {
          domain_name = "${data.terraform_multi_region_infra_bucket.s3_bucket_id}.s3.${var.region}.amazonaws.com"
          origin_id   = var.cloudfront_s3_origin_id
        }
      }

      default_cache_behavior = {
        target_origin_id       = var.cloudfront_s3_origin_id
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
  }
}
