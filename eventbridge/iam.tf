module "create_eventbridge_lambda_additional_policy" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules/terraform-aws-iam/modules/iam-policy?ref=main"
  count  = var.is_primary ? 1 : 0
  name   = "${var.prefix_company}-iam-create-eventbridge-lambda-policy-${var.env}"
  policy = data.aws_iam_policy_document.eventbridge_create_lambda_additional_permissions.json
  tags   = local.tags
}