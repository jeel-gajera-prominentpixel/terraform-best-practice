output "bucket-id" {
  description = "Name of the s3 bucket."
  value = local.my_bucket_name
}

output "bucket-arn" {
  description = "ARN of the s3 bucket."
  value = local.my_bucket_arn
}

output "core-bucket-id" {
  description = "Name of the core s3 bucket."
  value = local.core_bucket_name
}

output "core-bucket-arn" {
  description = "ARN of the core s3 bucket."
  value = local.core_bucket_arn
}

output "kms_key_id" {
  value = module.kms.key_id
}

output "kms_key_arn" {
  value = module.kms.key_arn
}

output "lambda_function_name" {
  description = "Name of the Lambda function"
  value       = module.lambda_function.lambda_function_name
}
 
output "lambda_function_arn" {
  description = "ARN of the Lambda function"
  value       = module.lambda_function.lambda_function_arn
}

output "apigv2_arn" {
  description = "API Gateway v2 ARN"
  value       = module.api_gateway_v2.api_arn
}

output "apigv2_invoke_url" {
  description = "Invoke URL of the deployed API Gateway stage"
  value       = module.api_gateway_v2.api_endpoint
}

output "apigv2_integration_http_url" {
  description = "HTTP Integration backend URL"
  value       = local.apigv2_domain_name
}

output "iam_policy_arn" {
  value = module.iam_policy.arn
}

output "iam_policy_name" {
  value = module.iam_policy.name
}

output "iam_role_arn" {
  value = module.iam_role.arn
}

output "iam_role_name" {
  value = module.iam_role.name
}


output "dynamodb_table_arn" {
  description = "The ARN of the DynamoDB table"
  value       = module.dynamodb_table.dynamodb_table_arn
}
