data "aws_s3_bucket" "website_s3" {
  bucket = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}"
}

data "aws_sns_topic" "MyTopic" {
  name = "MyTopic"
}

data "aws_s3_bucket" "core_s3_bucket" {
  bucket = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}-core"
}

data "aws_cloudfront_distribution" "website_s3" {
  id = module.cloudfront.cloudfront_distribution_id
}

data "aws_iam_policy_document" "s3_list_policy" {
  statement {
    sid    = "VisualEditor0"
    effect = "Allow"

    actions = [
      "s3:ListAllMyBuckets",
      "s3:ListBucket",
    ]

    resources = ["*"] 
  }
}
