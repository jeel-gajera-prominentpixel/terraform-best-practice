module "lambda_function" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-lambda?ref=v1.0.0"

  function_name = "${var.prefix_company}-lmda-${var.lambda_name}-${local.prefix_region_map[var.region]}-${var.env}"
  handler       = var.lambda_handler
  runtime       = "python3.11"
  create_role   = true
  publish       = true
  source_path   = "${path.module}/lambda_code"

  tags = local.tags


  environment_variables = {
    created_by = "terraform"
  }

  ignore_source_code_hash = true
  quiet_archive_local_exec = true

}

