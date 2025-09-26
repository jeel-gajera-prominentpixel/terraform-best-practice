module "iam_policy" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-iam//modules/iam-policy?ref=v1.0.0"


  name = "${var.prefix_company}-iam-${var.iam_policy_name}-${local.prefix_region_map[var.region]}-${var.env}"

  description = var.iam_policy_description
  policy      = data.aws_iam_policy_document.s3_list_policy.json

  tags = local.tags
}