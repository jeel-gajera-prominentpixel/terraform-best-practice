output "bucket_id" {
  description = "Name of the S3 bucket."
  value       = local.website_bucket_name
}

output "bucket_arn" {
  description = "ARN of the S3 bucket."
  value       = local.website_bucket_arn
}

output "static_website_url" {
  description = "Url of the S3 bucket static website."
  value       = local.s3_static_website_hosting_domain
}

output "core_bucket_id" {
  description = "Name of the core S3 bucket."
  value       = local.core_bucket_name
}

output "core_bucket_arn" {
  description = "ARN of the core S3 bucket."
  value       = local.core_bucket_arn
}

output "kms_key_id" {
  description = "ID of the KMS key used for encryption."
  value       = module.kms.key_id
}

output "kms_key_arn" {
  description = "ARN of the KMS key used for encryption."
  value       = module.kms.key_arn
}

output "lambda_function_name" {
  description = "Name of the Lambda function."
  value       = module.lambda_function.lambda_function_name
}

output "lambda_function_arn" {
  description = "ARN of the Lambda function."
  value       = module.lambda_function.lambda_function_arn
}

output "apigv2_arn" {
  description = "API Gateway v2 resource ARN."
  value       = module.api_gateway_v2.api_arn
}

output "apigv2_invoke_url" {
  description = "Invoke URL of the deployed API Gateway stage."
  value       = module.api_gateway_v2.api_endpoint
}

output "apigv2_integration_http_url" {
  description = "HTTP Integration backend URL for API Gateway."
  value       = local.apigv2_domain_name
}

output "iam_policy_arn" {
  description = "ARN of the IAM policy."
  value       = module.iam_policy.arn
}

output "iam_policy_name" {
  description = "Name of the IAM policy."
  value       = module.iam_policy.name
}

output "iam_role_arn" {
  description = "ARN of the IAM role."
  value       = module.iam_role.arn
}

output "iam_role_name" {
  description = "Name of the IAM role."
  value       = module.iam_role.name
}

output "dynamodb_table_arn" {
  description = "ARN of the DynamoDB table."
  value       = module.dynamodb_table.dynamodb_table_arn
}

output "sns_topic_arn" {
  description = "ARN of the SNS topic."
  value       = module.sns.topic_arn
}


output "sns_subscription_endpoint_arn" {
  description = "ARN of the SNS topic subscription arn."
  value       = module.sns.subscriptions["email"]["arn"]
}

output "sns_subscription_endpoint" {
  description = "ARN of the SNS topic subscription endpoint."
  value       = module.sns.subscriptions["email"]["endpoint"]
}



