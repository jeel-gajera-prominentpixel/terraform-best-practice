module "apigv1" {
  source                       = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-apigwv1-wrapper?ref=develop"

  name                         = "jg-example-apiv1-rest"
  description                  = "test desc"
  authorization                = "NONE"
  types                        = "REGIONAL"
  stage_name                   = "dev"
  resource_paths = {
    "/" = { create_method = false }
  }
  tags = local.tags
  depends_on = [ module.lambda_function ]
}
