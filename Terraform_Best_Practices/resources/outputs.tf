output "bucket-id" {
  value = local.my_bucket_name
}

output "bucket-arn" {
  value = local.my_bucket_arn
}



output "core-bucket-id" {
  value = local.core_bucket_name
}

output "core-bucket-arn" {
  value = local.core_bucket_arn
}


output "lambda_function_name" {
  description = "Name of the Lambda function"
  value       = module.lambda_function.lambda_function_name
}
 
output "lambda_function_arn" {
  description = "ARN of the Lambda function"
  value       = module.lambda_function.lambda_function_arn
}
