locals {
  prefix_region_map = {
    "af-south-1"     = "afs1"
    "ap-east-1"      = "ape1"
    "ap-northeast-1" = "apne1"
    "ap-northeast-2" = "apne2"
    "ap-northeast-3" = "apne3"
    "ap-south-1"     = "aps1"
    "ap-south-2"     = "aps2"
    "ap-southeast-1" = "apse1"
    "ap-southeast-2" = "apse2"
    "ap-southeast-3" = "apse3"
    "ap-southeast-4" = "apse4"
    "ap-southeast-5" = "apse5"
    "ap-southeast-7" = "apse7"
    "ca-central-1"   = "cac1"
    "ca-west-1"      = "caw1"
    "cn-north-1"     = "cnn1"
    "cn-northwest-1" = "cnnw1"
    "eu-central-1"   = "euc1"
    "eu-central-2"   = "euc2"
    "eu-north-1"     = "eun1"
    "eu-south-1"     = "eus1"
    "eu-south-2"     = "eus2"
    "eu-west-1"      = "euw1"
    "eu-west-2"      = "euw2"
    "eu-west-3"      = "euw3"
    "il-central-1"   = "ilc1"
    "me-central-1"   = "mec1"
    "me-south-1"     = "mes1"
    "mx-central-1"   = "mxc1"
    "sa-east-1"      = "sae1"
    "us-east-1"      = "use1"
    "us-east-2"      = "use2"
    "us-gov-east-1"  = "usge1"
    "us-gov-west-1"  = "usgw1"
    "us-west-1"      = "usw1"
    "us-west-2"      = "usw2"
  }
  region_prefix = local.prefix_region_map["${var.region}"]
  tags = {
    name       = var.cloudfront_distribution_name
    company    = var.company
    env        = var.env
    repository = var.repo_url
    created_by = "Terraform"
    region     = var.region
  }
  
  origin_access_control = {
    "s3_bucket_1" = {
      description      = "Origin Access Control for S3"
      origin_type      = "s3"
      signing_behavior = "always"
      signing_protocol = "sigv4"
    }
    "${data.aws_s3_bucket.terraform_multi_region_infra_bucket.id}" = {
      description      = "Origin Access Control for S3"
      origin_type      = "s3"
      signing_behavior = "always"
      signing_protocol = "sigv4"
    }
    "${data.aws_s3_bucket.cfn_bucket.id}" = {
      description      = "Origin Access Control for S3"
      origin_type      = "s3"
      signing_behavior = "always"
      signing_protocol = "sigv4"
    }
  }

  origin = {
    "${data.aws_s3_bucket.terraform_multi_region_infra_bucket.id}" = {
      domain_name = data.aws_s3_bucket.terraform_multi_region_infra_bucket.bucket_domain_name
      origin_id   = var.cloudfront_origin_id
      origin_access_control_key = "${data.aws_s3_bucket.terraform_multi_region_infra_bucket.id}"
      origin_path = "/Frontend/dist/index"
    }
    "${data.aws_s3_bucket.cfn_bucket.id}" = {
      domain_name = data.aws_s3_bucket.cfn_bucket.bucket_domain_name
      origin_id   = "${data.aws_s3_bucket.cfn_bucket.id}"
      origin_access_control_key = "${data.aws_s3_bucket.cfn_bucket.id}"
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

  ordered_cache_behavior = [
    {
      path_pattern               = "/api/v1/*"
      target_origin_id           = "${data.aws_s3_bucket.cfn_bucket.id}"
      viewer_protocol_policy     = "redirect-to-https"
      allowed_methods            = ["GET", "HEAD"]
    }
  ]

  restrictions = {
    geo_restriction = {
      restriction_type = "none"
      locations        = []
    }
  }
}
