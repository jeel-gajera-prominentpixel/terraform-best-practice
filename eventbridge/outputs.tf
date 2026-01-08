output "lambda" {
  value = module.lambda_function.arn
}

output "eventbridge" {
  value = module.eventbridge.arn
}