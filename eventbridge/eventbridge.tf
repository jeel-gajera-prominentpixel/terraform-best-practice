# module "create_eventbridge_schedule" {
#   source               = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules-wrapper/terraform-aws-eventbridge-wrapper?ref=main"
#   create_bus           = false

#   # role_name            = format("%s-iam-eventbridge-trigger-role-%s-%s", var.prefix_company, local.prefix_region, var.env)
#    # Required naming inputs
#   company_prefix = var.prefix_company
#   company        = "jeelgajera"
#   application    = "scheduler"
#   environment    = var.env
#   region_suffix  = local.region_prefix
#   schedules = {
#     lambda_rate_schedule = {
#       description         = "Invoke Lambda every 1 minutes"
#       schedule_expression = "rate(1 minutes)"
      
#       flexible_time_window = {
#         mode = "OFF"
#       }
#       # role_name            = format("%s-iam-eventbridge-trigger-role-%s-%s", var.prefix_company, local.prefix_region, var.env)
#       # Target configuration
#       arn = module.lambda_function.lambda_function_arn
      
#       # IAM permissions
#       create_role          = true
#       attach_lambda_policy = true
#       lambda_target_arns   = [module.lambda_function.lambda_function_arn]
#     }
#   }
#   tags = local.tags
# }
 
 

 module "eventbridge" {
  source  = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//jb-ccaas-terraform-modules-wrapper/jb-terraform-aws-eventbridge?ref=develop"

  create_bus = false  # Use default event bus
  bus_name   = "default"
  # Create schedules using EventBridge Scheduler
  # create_schedules = true
  # create_role      = false

  # Required naming inputs
  prefix_company = var.prefix_company
  application    = "scheduler"
  prefix_region  = local.region_prefix
  lob            = "poc"
  env            = var.env

  rules = {
    invoke_lambda = {
      description         = "Trigger for a Lambda"
      schedule_expression = "rate(5 minutes)"
      role_arn            = module.eventbridge_scheduler_role.iam_role_arn
    }
  }

  targets = {
    crons = [
      {
        name  = "lambda-invoke-schedular"
        arn   = module.lambda_function.lambda_function_arn
        input = jsonencode({ "job" : "cron-by-rate" })
      }
    ]
  }

  tags = {
    Name        = "lambda-invoke-scheduler"
    Environment = "poc"
    ManagedBy   = "Terraform"
  }
}