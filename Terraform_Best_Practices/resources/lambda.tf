module "lambda" {
  source  = "terraform-aws-modules/lambda/aws"
  version = "8.1.0"

  function_name = "${var.prefix_company}-lmda-${var.lambda_name}-${local.prefix_region_map[var.region]}-${var.env}"
  handler       = var.lambda_handler
  runtime       = "python3.11"
  create_role   = true
  publish       = true
  source_path   = "${path.module}/lambda_code"

  tags = local.tags


  destination_on_success = local.sns_topic_arn
    
}


