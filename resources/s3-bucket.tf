module "s3_bucket" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-s3-bucket?ref=main"

  create_bucket = false
  bucket        = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}"
  acl           = null

  block_public_acls = var.s3_block_public_acls_false
  tags              = local.tags

  website = local.website

  server_side_encryption_configuration = local.sse_rule

  versioning = {
    enabled = var.bucket_versioning
  }

  lifecycle_rule = local.lifecycle_rule_s3



}

module "s3_bucket_core" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-s3-bucket?ref=main"


  create_bucket = false
  bucket        = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}-core"
  acl           = null

  block_public_acls = var.s3_block_public_acls_true
  tags              = local.tags


  server_side_encryption_configuration = local.sse_rule

  versioning = {
    enabled = var.core_bucket_versioning
  }

  lifecycle_rule = local.lifecycle_rule_s3

}

