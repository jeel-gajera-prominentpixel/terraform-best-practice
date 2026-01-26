# module "lambda_function" {
#   source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-lambda?ref=v1.0.0"

#   function_name = "${var.prefix_company}-lmda-${var.lambda_name}-${local.prefix_region_map[var.region]}-${var.env}"
#   handler       = var.lambda_handler
#   runtime       = "python3.11"
#   create_role   = true
#   publish       = true
#   source_path   = "${path.module}/lambda_code"

#   tags = local.tags


#   environment_variables = {
#     created_by = "terraform"
#   }

#   ignore_source_code_hash = true
#   quiet_archive_local_exec = true

# }

module "lambda_function" {
  source  = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//jb-ccaas-terraform-modules-wrapper/jb-terraform-aws-lambda?ref=develop"

  # Required naming inputs
  prefix_company = var.prefix_company
  application    = var.lambda_name
  prefix_region  = local.region_prefix
  lob            = "poc"
  env            = var.env

  # function_name = "${var.prefix_company}-lmda-${var.lambda_name}-${local.prefix_region_map[var.region]}-${var.env}"
  description   = "Lambda function triggered by EventBridge Scheduler"
  handler       = "schedule.lambda_handler"
  runtime       = "python3.11"
  timeout       = 60
  memory_size   = 128

  create_role   = true
  publish       = true
  
  local_existing_package = "${path.module}/lambda_code/lambda_function.zip"
  ignore_source_code_hash = true
  environment_variables = {
    ENVIRONMENT = "poc"
    LOG_LEVEL   = "INFO"
    # SNS_TOPIC_ARN = module.sns.topic_arn
  }

  tags = {
    Name        = "${var.prefix_company}-lmda-${var.lambda_name}-${local.prefix_region_map[var.region]}-${var.env}"
    Environment = "poc"
  }
}

