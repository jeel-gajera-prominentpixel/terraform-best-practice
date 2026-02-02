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
  handler       = "index.handler"
  runtime       = "nodejs24.x"
  timeout       = 60
  memory_size   = 128

  create_role   = true
  publish       = true
  
  local_existing_package = "${path.module}/lambda_code/lambda_node_function.zip"
  ignore_source_code_hash = true
  environment_variables = {}

  tags = {
    Name        = "${var.prefix_company}-lmda-${var.lambda_name}-${local.prefix_region_map[var.region]}-${var.env}"
    Environment = "poc"
  }
}

