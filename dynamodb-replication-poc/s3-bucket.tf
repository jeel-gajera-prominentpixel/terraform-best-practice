# module "s3_bucket" {
#   source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-s3-bucket?ref=v1.0.0"
#   create_bucket = var.is_primary
#   bucket        = "${var.prefix_company}-s3-${var.bucket_name}-${local.prefix_region_map[var.region]}-${var.env}"
#   acl           = null
#   lifecycle_rule = var.is_primary ? local.s3_lifecycle_rules : []
#   block_public_acls = true
#   tags              = local.tags


#   versioning = {
#     enabled = var.bucket_versioning
#   }

#   force_destroy = true
# }




