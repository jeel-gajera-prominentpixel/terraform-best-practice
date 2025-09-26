module "api_gateway_v2" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-apigateway-v2?ref=v1.0.0"


  name            = "${var.prefix_company}-apigv2-${var.apigv2_name}-${local.prefix_region_map[var.region]}-${var.env}"
  description     = var.apigv2_description
  protocol_type   = var.apigv2_protocol_type
  ip_address_type = var.apigv2_ip_type



  create_domain_name    = false
  create_domain_records = false


  routes = {

    "$default" = {
      integration = {
        type                 = var.apigv2_integration_type
        uri                  = local.apigv2_domain_name
        method               = "GET"
        timeout_milliseconds = 30000
      }

      cors_configuration = {
        allow_origins = ["*"]
        allow_methods = ["GET"]
      }
    }
  }

  stage_name   = var.apigv2_stage_name
  deploy_stage = true

  tags = local.tags
  depends_on = [ module.cloudfront ]
}
