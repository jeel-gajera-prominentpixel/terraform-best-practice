module "kms" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-kms?ref=v1.0.0"


  tags    = local.tags
  create  = false
  aliases = var.kms_key_alias

  deletion_window_in_days = var.key_retention_in_days
  enable_key_rotation     = var.enable_key_rotation
  region                  = var.region

  multi_region = false

  description       = var.kms_key_description
  is_enabled        = var.is_enabled
  key_usage         = var.key_usage
  
}