# module "amazon_connect" {
#   source                            = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules-wrapper/terraform-aws-amazonconnect-wrapper?ref=main"
#   region_prefix                     = local.region_prefix
#   company_prefix                    = var.prefix_company
#   env                               = var.env
#   name                              = "digiclarity-training"
#   create_instance                   = false
#   instance_identity_management_type = "SAML"
#   multi_party_conference_enabled    = false
#   instance_id                       = data.aws_connect_instance.amazon_connect[0].id
#   queues                            = { for k, v in local.queues : k => v if var.is_primary }
#   # quick_connects                    = { for k, v in local.quick_connects : k => v if var.is_primary }
#   tags                              = local.tags
# }