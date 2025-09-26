module "s3_bucket" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-s3-bucket?ref=v1.0.0"

  bucket        = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}"
  acl           = null

  block_public_acls = var.s3_block_public_acls_false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
  tags              = local.tags

  website = local.website
  
  attach_policy = true
  policy = data.aws_iam_policy_document.s3_bucket_policy.json
  
  server_side_encryption_configuration = local.sse_rule

  versioning = {
    enabled = var.bucket_versioning
  }

  force_destroy = true
}




