data "aws_connect_instance" "amazon_connect" {
  instance_alias = "digiclarity-training"
}

data "aws_api_gateway_resource" "backend_resource" {
  rest_api_id = module.backend_api.apigatewayv1_api_id
  path        = "/"
  depends_on  = [module.backend_api]
}

# data "aws_api_gateway_resource" "chat_proxy_resource" {
#   rest_api_id = module.backend_api.apigatewayv1_api_id
#   path        = "/{proxy+}"
#   depends_on  = [module.backend_api_resource]
# }
 
# data "aws_api_gateway_resource" "ccv_resource" {
#   rest_api_id = module.backend_api.apigatewayv1_api_id
#   path        = "/ccv"
#   depends_on  = [module.backend_api_resource]
# }

# data "aws_api_gateway_resource" "ceo_resource" {
#   rest_api_id = module.backend_api.apigatewayv1_api_id
#   path        = "/ceo"
#   depends_on  = [module.backend_api_resource]
# }

# data "aws_api_gateway_resource" "ihc_resource" {
#   rest_api_id = module.backend_api.apigatewayv1_api_id
#   path        = "/ihc"
#   depends_on  = [module.backend_api_resource]
# }