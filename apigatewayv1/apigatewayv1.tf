module "apigv1" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-apigwv1-wrapper?ref=develop"

  name        = "jg-example-apiv1-rest"
  description = "REST API for jg-example-apiv1-rest"
  authorization                = "NONE"
  rest_api_endpoint_type = "REGIONAL"

  gateway_integration_type = "AWS_PROXY"
  integration_http_method  = "POST"
  integration_uri          = module.lambda_function.lambda_function_arn

  api_resources = {
    proxy = {
      path_part   = "{proxy+}"
      http_method = "ANY"
      uri         = module.lambda_function.lambda_function_arn
    }
  }

  rest_api_stage_name = "dev"
  tags                = local.tags

  depends_on = [module.lambda_function]
}
