module "iam_role" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-iam//modules/iam-role?ref=v1.0.0"

  name = "${var.prefix_company}-iam-${var.iam_policy_name}-${var.iam_role_name}-${local.prefix_region_map[var.region]}-${var.env}"

  use_name_prefix = false

  policies = {
    s3_list_only = module.iam_policy.arn
  }

  trust_policy_permissions = {
    TrustRoleAndServiceToAssume = {
      actions = [
        "sts:AssumeRole",
        "sts:TagSession"
      ]
      principals = [{
        type        = "Service"
        identifiers = ["s3.amazonaws.com"]
      }]
  } }

  tags = local.tags
}
