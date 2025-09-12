module "kms" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-kms?ref=main"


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
  policy            = var.policy
  key_users         = var.key_users
  key_owners        = var.key_owners
  key_service_users = var.key_service_users
}