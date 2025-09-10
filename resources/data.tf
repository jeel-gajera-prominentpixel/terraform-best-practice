data "aws_s3_bucket" "website_s3" {
  bucket = module.s3_bucket.s3_bucket_id
}

# data "aws_sns_topic" "sns_topic" {
#   name = module.sns.topic_name
# }

data "aws_s3_bucket" "core_s3_bucket" {
  bucket = module.s3_bucket_core.s3_bucket_id
}

data "aws_cloudfront_distribution" "website_s3_cdn" {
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
