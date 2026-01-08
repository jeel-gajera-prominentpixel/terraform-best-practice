module "eventbridge" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules-wrapper/terraform-aws-eventbridge-wrapper?ref=main"

  # Required naming inputs
  company_prefix = "pp"
  company        = "prominentpixel"
  application    = "scheduler"
  environment    = "dev"
  region_suffix  = "use1"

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
      lambda_target_arns   = [
        module.lambda_function.lambda_function_arn
      ]

      # SINGLE target (Lambda)
      target = {
        arn = module.lambda_function.lambda_function_arn

        input = jsonencode({
          source = "eventbridge-scheduler"
          task   = "periodic-job"
        })
      }
    }
  }

  tags = {
    Project = "scheduler-demo"
    Env     = "dev"
  }
}
