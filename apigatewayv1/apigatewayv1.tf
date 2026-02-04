module "apigv1" {
  source                       = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-apigwv1-wrapper?ref=develop"

   enabled         = true
  create_rest_api = true

  # API basics
  name                 = "jg-example-apiv1-rest"
  rest_api_description = "REST API for jg-example-apiv1-rest"
  rest_api_endpoint_type = "REGIONAL"

  # Root method ( / )
  create_rest_api_gateway_resource    = true
  create_rest_api_gateway_method      = true
  create_rest_api_gateway_integration = true
  http_method                         = "ANY"
  authorization                       = "NONE"

  gateway_integration_type  = "AWS_PROXY"
  integration_http_method   = "POST"
  integration_uri           = module.lambda_function.lambda_function_arn

  api_resources = {
    "{proxy+}" = {
      path_part   = "{proxy+}"
      http_method = "ANY"
      uri         = module.lambda_function.lambda_function_arn
    }

  }

  # Deployment + stage
  create_rest_api_deployment    = true
  create_rest_api_gateway_stage = true
  rest_api_stage_name           = "dev"

  xray_tracing_enabled = true

  tags = local.tags
  depends_on = [ module.lambda_function ]
}
