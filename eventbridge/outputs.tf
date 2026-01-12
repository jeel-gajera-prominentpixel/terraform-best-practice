output "lambda" {
  value = module.lambda_function.lambda_function_arn
}

output "eventbridge_scheduler_role_arn" {
  value = module.eventbridge_scheduler_role.iam_role_arn
}

output "eventbridge_schedule_arns" {
  value       = one(module.eventbridge[*].eventbridge_schedule_arns)
}
