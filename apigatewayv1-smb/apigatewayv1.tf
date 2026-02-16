# 1. Create the REST API
module "backend_api" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"
  create_api    = true # <-- MUST BE UNCOMMENTED TO CREATE THE API
  name          = "jg-example-apiv1-rest-using-smb-module"
  description   = "API Gateway for Backend Application. REST API"
  authorization = "NONE"
  types         = "REGIONAL"
  stage_name = var.stage_name
  # create_method = true # <-- MUST BE UNCOMMENTED TO CREATE THE DEPLOYMENT/STAGE
  # enable_logs = true # <-- MUST BE UNCOMMENTED TO ENABLE LOGS
  resource_paths = {
    "/" = { 
      create_method           = false   
      }
  }
  tags = local.tags
}

module "backend_api_resource" {
  source                = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"
  description           = "API Gateway for Backend Application. REST API"
  create_api            = false
  rest_api_id           = module.backend_api.apigatewayv1_api_id
  create_child_resource = true  
  stage_name = var.stage_name

  resource_paths = {
    "{proxy+}" = {
      create_method = false
      parent_id     = module.backend_api.apigatewayv1_root_resource_id
    }
    "ccv" = {
      create_method = false
      parent_id     = module.backend_api.apigatewayv1_root_resource_id
    }
    "ceo" = {
      create_method = false
      parent_id     = module.backend_api.apigatewayv1_root_resource_id
    }
    "ihc" = {
      create_method = false
      parent_id     = module.backend_api.apigatewayv1_root_resource_id
    }
  }
  tags = local.tags

}


# 2 Configure the Resource (/) with ANY method and Lambda Integration
module "backend_api_any_method" {
  depends_on  = [module.lambda_function,module.backend_api_resource, module.backend_api]
  source      = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"
  description = "API Gateway for Backend Application. REST API"
  # Flag to skip API creation/stage creation since it's done in module "backend_api"
  create_api            = false
  create_child_resource = false
  create_method         = false # Re-deploy to include this method
  # IDs from the created API
  rest_api_id            = module.backend_api.apigatewayv1_api_id
  rest_api_execution_arn = module.backend_api.apigatewayv1_api_execution_arn
  stage_name = var.stage_name
  resource_paths = {
    "/" = {
      resource_id             = module.backend_api.apigatewayv1_root_resource_id
      create_method           = true
      lambda_arn              = module.lambda_function.lambda_function_arn
      http_method             = "ANY"
      integration_http_method = "POST"
      type                    = "AWS_PROXY"
      authorization           = "NONE"
      add_invoke              = true
      authorization           = "NONE"
      authorizer_id           = null
      request_parameters     = {}
      integration_parameters = {}
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {}
      }
    }
    "{proxy+}" = {
      resource_id             = module.backend_api_resource.child_resource_ids["{proxy+}"]
      create_method           = true
      lambda_arn              = module.lambda_function.lambda_function_arn
      http_method             = "ANY"
      integration_http_method = "POST"
      type                    = "AWS_PROXY"
      authorization           = "NONE"
      add_invoke              = true
      authorization           = "NONE"
      authorizer_id           = null
      request_parameters     = {}
      integration_parameters = {}
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {
          "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
          "method.response.header.Access-Control-Allow-Methods" = "'DELETE,GET,HEAD,OPTIONS,PATCH,POST,PUT'"
          "method.response.header.Access-Control-Allow-Origin"  = "'*'"
        }
      }
    }
    "ccv" = {
      resource_id             = module.backend_api_resource.child_resource_ids["ccv"]
      create_method           = true
      lambda_arn              = module.lambda_function.lambda_function_arn
      http_method             = "ANY"
      integration_http_method = "POST"
      type                    = "AWS_PROXY"
      authorization           = "NONE"
      add_invoke              = true
      authorization           = "NONE"
      authorizer_id           = null
      request_parameters     = {}
      integration_parameters = {}
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {}
      }
    }
    "ceo" = {
      resource_id             = module.backend_api_resource.child_resource_ids["ceo"]
      create_method           = true
      lambda_arn              = module.lambda_function.lambda_function_arn
      http_method             = "ANY"
      integration_http_method = "POST"
      type                    = "AWS_PROXY"
      authorization           = "NONE"
      add_invoke              = true
      authorization           = "NONE"
      authorizer_id           = null
      request_parameters     = {}
      integration_parameters = {}
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {}
      }
    }
  }
  method_response_params = {
     "/" = {
      status_code = "200"
      response_parameters = {}
      response_models = {
        "application/json" = "Empty"
      }
    }
    "{proxy+}" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
    "ccv" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
    "ceo" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
  }
  tags = local.tags
}

# 3 Configure the Resource (/) with GET method and Lambda Integration
module "backend_api_get_method" {
  depends_on  = [module.lambda_function,module.backend_api_resource, module.backend_api]
  source      = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"
  description = "API Gateway for Backend Application. REST API"
  create_api            = false
  create_child_resource = false
  create_method         = false # Re-deploy to include this method
  rest_api_id            = module.backend_api.apigatewayv1_api_id
  rest_api_execution_arn = module.backend_api.apigatewayv1_api_execution_arn
  stage_name = var.stage_name
  resource_paths = {
    "ihc" = {
      resource_id             = module.backend_api_resource.child_resource_ids["ihc"]
      create_method           = true
      lambda_arn              = module.lambda_function.lambda_function_arn
      http_method             = "GET"
      integration_http_method = "POST"
      type                    = "AWS_PROXY"
      authorization           = "NONE"
      add_invoke              = true
      authorizer_id           = null
      request_parameters      = {}
      integration_parameters  = {}
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {
          "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
          "method.response.header.Access-Control-Allow-Methods" = "'GET'"
          "method.response.header.Access-Control-Allow-Origin"  = "'*'"
        }
      }
    }
  }
  method_response_params = {
    "ihc" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
  }
  tags = local.tags
}
 
# 4 Add CORS (OPTIONS) Method on the Resource
module "proxy_api_cors_method" {
  depends_on = [module.backend_api]
  source     = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"

  create_api              = false
  create_child_resource   = false
  create_method           = false
  description             = "API Gateway for Backend Application. REST API"
  stage_name              = var.stage_name
  rest_api_id             = module.backend_api.apigatewayv1_api_id
  rest_api_execution_arn  = module.backend_api.apigatewayv1_api_execution_arn

  resource_paths = {
    "/" = {
      resource_id             = module.backend_api.apigatewayv1_root_resource_id
      create_method           = true
      lambda_arn              = null
      http_method             = "OPTIONS"
      type                    = "MOCK"
      authorization           = "NONE"
      add_invoke              = false
      request_parameters      = {}
      integration_parameters  = {}
      
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {
          "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
          "method.response.header.Access-Control-Allow-Methods" = "'DELETE,GET,HEAD,OPTIONS,PATCH,POST,PUT'"
          "method.response.header.Access-Control-Allow-Origin"  = "'*'"
        }
      }
    }
    "{proxy+}" = {
      resource_id             = module.backend_api_resource.child_resource_ids["{proxy+}"]
      create_method           = true
      lambda_arn              = null
      http_method             = "OPTIONS"
      type                    = "MOCK"
      authorization           = "NONE"
      add_invoke              = false
      request_parameters      = {}
      integration_parameters  = {}
      
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {
          "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
          "method.response.header.Access-Control-Allow-Methods" = "'DELETE,GET,HEAD,OPTIONS,PATCH,POST,PUT'"
          "method.response.header.Access-Control-Allow-Origin"  = "'*'"
        }
      }
    }
    "ccv" = {
      resource_id             = module.backend_api_resource.child_resource_ids["ccv"]
      create_method           = true
      lambda_arn              = null
      http_method             = "OPTIONS"
      type                    = "MOCK"
      authorization           = "NONE"
      add_invoke              = false
      request_parameters      = {}
      integration_parameters  = {}
      
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {
          "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
          "method.response.header.Access-Control-Allow-Methods" = "'DELETE,GET,HEAD,OPTIONS,PATCH,POST,PUT'"
          "method.response.header.Access-Control-Allow-Origin"  = "'*'"
        }
      }
    }
    "ceo" = {
      resource_id             = module.backend_api_resource.child_resource_ids["ceo"]
      create_method           = true
      lambda_arn              = null
      http_method             = "OPTIONS"
      type                    = "MOCK"
      authorization           = "NONE"
      add_invoke              = false
      request_parameters      = {}
      integration_parameters  = {}
      
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {
          "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
          "method.response.header.Access-Control-Allow-Methods" = "'DELETE,GET,HEAD,OPTIONS,PATCH,POST,PUT'"
          "method.response.header.Access-Control-Allow-Origin"  = "'*'"
        }
      }
    }
  }

  method_response_params = {
    "/" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
    "{proxy+}" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
    "ceo" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
    "ccv" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
  }

  tags = local.tags
}

# 5 Configure the Resource (/api) with GET method and Lambda Integration

module "backend_ihc_api_resource" {
  source                = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"
  description           = "API Gateway for Backend Application. REST API"
  create_api            = false
  rest_api_id           = module.backend_api.apigatewayv1_api_id
  create_child_resource = true  
  stage_name = var.stage_name

  resource_paths = {
    "api" = {
      create_method = false
      parent_id     = module.backend_api_resource.child_resource_ids["ihc"]
    }
  }
  tags = local.tags

}

module "backend_ihc_api_get_method" {
  depends_on  = [module.lambda_function,module.backend_api_resource, module.backend_api]
  source      = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"
  description = "API Gateway for Backend Application. REST API"
  create_api            = false
  create_child_resource = false
  create_method         = false # Re-deploy to include this method
  rest_api_id            = module.backend_api.apigatewayv1_api_id
  rest_api_execution_arn = module.backend_api.apigatewayv1_api_execution_arn
  stage_name = var.stage_name
  resource_paths = {
    "api" = {
      resource_id             = module.backend_ihc_api_resource.child_resource_ids["api"]
      create_method           = true
      lambda_arn              = module.lambda_function.lambda_function_arn
      http_method             = "GET"
      integration_http_method = "POST"
      type                    = "AWS_PROXY"
      authorization           = "NONE"
      add_invoke              = true
      authorizer_id           = null
      request_parameters      = {}
      integration_parameters  = {}
      integration_response_configuration = {
        status_code = "200"
        response_parameters = {
          "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
          "method.response.header.Access-Control-Allow-Methods" = "'GET'"
          "method.response.header.Access-Control-Allow-Origin"  = "'*'"
        }
      }
    }
  }
  method_response_params = {
    "api" = {
      status_code = "200"
      response_parameters = {
        "method.response.header.Access-Control-Allow-Headers" = true
        "method.response.header.Access-Control-Allow-Methods" = true
        "method.response.header.Access-Control-Allow-Origin"  = true
      }
      response_models = {
        "application/json" = "Empty"
      }
    }
  }
  tags = local.tags
}

# 6. Trigger Deployment (LAST MODULE)
module "backend_api_deployment" {
  depends_on = [
    module.backend_api_any_method,
    module.backend_api_get_method,
    module.backend_ihc_api_get_method,
    module.proxy_api_cors_method
  ]
  source                 = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=develop"
  description            = "Trigger deployment after all methods are created"
  create_api             = false
  create_child_resource  = false
  create_method          = true  # <-- ONLY THIS MODULE DEPLOYS
  enable_logs = true # <-- MUST BE UNCOMMENTED TO ENABLE LOGS
  rest_api_id            = module.backend_api.apigatewayv1_api_id
  rest_api_execution_arn = module.backend_api.apigatewayv1_api_execution_arn
  stage_name             = var.stage_name
  
  resource_paths         = {}  # Empty - just triggering deployment
  
  tags = local.tags
}

# module "backend_api_root_resource" {
#   source                = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//apigwv1-wrapper?ref=feature/fixes"
#   description           = "API Gateway for Backend Application. REST API"
#   create_api            = false
#   rest_api_id           = module.backend_api.apigatewayv1_api_id
#   create_child_resource = false  
#   stage_name = var.stage_name

#   resource_paths = {
#     "{root}" = {
#       create_root_method = true
#       parent_id     = module.backend_api.apigatewayv1_root_resource_id
#       request_parameters      = {}
#     }
#   }
#   tags = local.tags

# }