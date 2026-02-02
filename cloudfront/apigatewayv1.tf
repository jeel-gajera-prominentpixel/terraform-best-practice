module "apigv1" {
  source                       = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-apigwv1-wrapper?ref=develop"

  name                         = "jg-example-apiv1-rest"
  description                  = "test desc"
  authorization                = "NONE"
  types                        = "REGIONAL"
  stage_name                   = "dev"
  resource_root_path           = "ANY"
  root_lambda_arn              = module.lambda_function.lambda_function_arn
  root_integration_http_method = "POST"
  root_integration_type        = "AWS_PROXY"
  status_code                  = var.root_status_code
  resource_paths = {
    "{proxy+}" = {
      lambda_arn              = module.lambda_function.lambda_function_arn
      http_method             = "ANY"
      integration_http_method = "POST"
      type                    = "AWS_PROXY"
      status_code             = "200"
    }
  }
  tags = local.tags
  depends_on = [ module.lambda_function ]
}
