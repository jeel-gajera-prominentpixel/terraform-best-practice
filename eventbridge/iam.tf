# module "create_eventbridge_lambda_additional_policy" {
#   source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules/terraform-aws-iam/modules/iam-policy?ref=main"
#   count  = var.is_primary ? 1 : 0
#   name   = "${var.prefix_company}-iam-create-eventbridge-lambda-policy-${var.env}"
#   policy = data.aws_iam_policy_document.eventbridge_create_lambda_additional_permissions.json
#   tags   = local.tags
# }

module "lambda_invoke_policy" {
  source  = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//jb-ccaas-terraform-modules-wrapper/jb-terraform-aws-iam/iam-policy?ref=develop"

  name        = module.lambda_function.lambda_function_name
  prefix_company = var.prefix_company
  application    = var.lambda_name
  prefix_region  = local.region_prefix
  lob            = "poc"
  env            = var.env
  description = "Allows EventBridge Scheduler to invoke Lambda"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "lambda:InvokeFunction"
        Resource = [module.lambda_function.lambda_function_arn,"${module.lambda_function.lambda_function_arn}/*"]
      },
      {
        Effect   = "Allow"
        Action   = "cases:SearchCases"
        Resource = ["arn:aws:cases:us-east-1:501046919017:domain/88d412d4-ea58-46be-8843-2f59bd0dc3a7/field/*"]
      },
      {
        Effect= "Allow",
        Action= "sns:Publish",
        Resource= "arn:aws:sns:us-east-1:501046919017:jg-sns-terraform_sns-use1-dev"
      }
    ]
  })

  tags = {
    Name        = module.lambda_function.lambda_function_name
    Environment = "poc"
  }
}


module "eventbridge_scheduler_role" {
  source  = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//jb-ccaas-terraform-modules-wrapper/jb-terraform-aws-iam/iam-assumable-roles?ref=develop"

  create_role             = true
  role_name               = "${module.lambda_function.lambda_function_name}-scheduler-role"
  role_requires_mfa       = false
  trusted_role_services   = ["scheduler.amazonaws.com"]

  # REQUIRED inputs
  prefix_company = var.prefix_company
  application    = "invoke-${var.lambda_name}"
  prefix_region  = local.prefix_region_map[var.region]
  lob             = "poc"
  env             = var.env
  
  # Attach custom policy for Lambda invocation
  custom_role_policy_arns = [module.lambda_invoke_policy.arn]

  tags = {
    Name        = "${module.lambda_function.lambda_function_name}-scheduler-role"
    Environment = "poc"
  }
}

