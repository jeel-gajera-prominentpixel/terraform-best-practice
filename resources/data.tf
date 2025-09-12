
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

data "aws_iam_policy_document" "s3_bucket_policy" {
  statement {
    sid    = "AllowPublic"
    effect = "Allow"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = ["s3:GetObject"]

    resources = ["${module.s3_bucket.s3_bucket_arn}/*"]
  }
}
