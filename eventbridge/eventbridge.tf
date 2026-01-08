module "eventbridge" {
  source = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//ccaas-terraform-modules-wrapper/terraform-aws-eventbridge-wrapper?ref=main"

  name        = "sample-scheduler"
  environment = "dev"

  create_role          = true
  attach_lambda_policy = true
  lambda_target_arns   = [module.lambda_function.arn]

  schedules = {
    lambda_rate_2_min = {
      description = "Invoke Lambda every 2 minutes"

      schedule_expression = "rate(2 minutes)"

      flexible_time_window = {
        mode = "OFF"
      }

      target = {
        arn = module.lambda_function.arn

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
