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
  tags = {
    company    = var.company
    env        = var.env
    repository = var.repo_url
    created_by = "Terraform"
    region     = var.region
  }
  website = {
    index_document = "index.html"
    error_document = "error.html"
  }

  lifecycle_rule_s3 = {
    id      = "log-expiration"
    enabled = true

    prefix = "logs/" # Apply to objects with this prefix

    tags = {
      rule        = "log"
      auto-delete = "true"
    }

    transition = [
      {
        days          = var.s3_storage_class["STANDARD_IA"].days
        storage_class = var.s3_storage_class["STANDARD_IA"].storage_class
      },
      {
        days          = var.s3_storage_class["GLACIER"].days
        storage_class = var.s3_storage_class["GLACIER"].storage_class
      }
    ]
  expiration = 90
  }
  

  sse_rule={
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }

  my_bucket_name     = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}"
  my_bucket_arn      = "arn:aws:s3:::${local.my_bucket_name}"
  core_bucket_name   = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}-core"
  core_bucket_arn    = "arn:aws:s3:::${local.core_bucket_name}"

  sns_topic_arn="arn:aws:sns:us-east-1:075617907030:MyTopic"

  s3_static_website_hosting_domain="${local.my_bucket_name}.s3-website-us-east-1.amazonaws.com"
  
  bucket_arn = "arn:aws:s3:::${local.my_bucket_name}"
  bucket_name="${local.my_bucket_name}"

  apigv2_domain_name="https://dk7w46vds8n29.cloudfront.net"

}
