module "eventbridge" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules-wrapper/terraform-aws-eventbridge-wrapper?ref=main"

    depends_on = [ module.lambda_function ]
  # Required naming inputs
  company_prefix = var.prefix_company
  company        = "jeelgajera"
  application    = "scheduler"
  environment    = var.env
  region_suffix  = local.region_prefix

  schedules = {
    lambda_rate_2_min = {
      description = "Invoke Lambda every 2 minutes"

      schedule_expression = "rate(2 minutes)"

      flexible_time_window = {
        mode = "OFF"
      }

      # Role + permission handled per-schedule
      create_role          = true
      attach_lambda_policy = true

      lambda_target_arns = [
        module.lambda_function.lambda_function_arn
      ]

      # Add this line to satisfy module's `each.value.arn` reference
      arn = module.lambda_function.lambda_function_arn
    }
  }

#   tags = {
#     Project = "scheduler-demo"
#     Env     = "dev"
#   }
}


module "create_eventbridge_schedule" {
  source               = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules-wrapper/terraform-aws-eventbridge-wrapper?ref=main"
  create_bus           = false

  # role_name            = format("%s-iam-eventbridge-trigger-role-%s-%s", var.prefix_company, local.prefix_region, var.env)
   # Required naming inputs
  company_prefix = var.prefix_company
  company        = "jeelgajera"
  application    = "scheduler"
  environment    = var.env
  region_suffix  = local.region_prefix
  schedules = {
    lambda_rate_schedule = {
      description         = "Invoke Lambda every 1 minutes"
      schedule_expression = "rate(1 minutes)"
      
      flexible_time_window = {
        mode = "OFF"
      }
      # role_name            = format("%s-iam-eventbridge-trigger-role-%s-%s", var.prefix_company, local.prefix_region, var.env)
      # Target configuration
      arn = module.lambda_function.lambda_function_arn
      
      # IAM permissions
      create_role          = true
      attach_lambda_policy = true
      lambda_target_arns   = [module.lambda_function.lambda_function_arn]
    }
  }
  tags = local.tags
}
 
 