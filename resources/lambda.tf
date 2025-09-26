module "lambda_function" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-lambda?ref=v1.0.0"

  function_name = "${var.prefix_company}-lmda-${var.lambda_name}-${local.prefix_region_map[var.region]}-${var.env}"
  handler       = var.lambda_handler
  runtime       = "python3.11"
  create_role   = true
  publish       = true
  source_path   = "${path.module}/lambda_code"

  tags = local.tags


  destination_on_success = local.sns_topic_arn

  attach_policy_statements = true
  policy_statements = {
    sns_publish = {
      effect    = "Allow"
      actions   = ["sns:Publish"]
      resources = [local.sns_topic_arn]
    }
    s3_read = {
      effect    = "Allow"
      actions   = ["s3:GetObject"]
      resources = ["arn:aws:s3:::${var.bucket_arn_lambda_trigger}/*"]
    }
  }

  environment_variables = {
    SNS_TOPIC_ARN = local.sns_topic_arn
  }

  allowed_triggers = {
    s3_put_object = {
      service    = "s3"
      source_arn = "arn:aws:s3:::${var.bucket_arn_lambda_trigger}"
    }
  }
  ignore_source_code_hash = true
  quiet_archive_local_exec = true

}


