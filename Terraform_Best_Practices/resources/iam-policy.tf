module "iam_policy" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-aws-iam.git//modules/iam-policy?ref=v6.2.1"


  name = "${var.prefix_company}-iam-${var.iam_policy_name}-${local.prefix_region_map[var.region]}-${var.env}"

  description = var.iam_policy_description
  policy      = file("${path.module}/aws_iam_policies/s3_list_only.json")

  tags = local.tags
}