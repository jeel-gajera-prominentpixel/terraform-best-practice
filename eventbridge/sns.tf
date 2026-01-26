# module "sns" {
#   source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-sns?ref=v1.0.0"

#   display_name = var.sns_display_name
#   name         = "${var.prefix_company}-sns-${var.sns_display_name}-${local.prefix_region_map[var.region]}-${var.env}"

#   tags = local.tags

#   subscriptions = {
#     email = {
#       protocol = var.sns_subscription_protocol
#       endpoint = var.sns_subscription_email_endpoint

#     }
#   }
# }
