
variable "region" {
  type        = string
  description = "AWS Region"
}
variable "env" {
  type        = string
  description = "environment type"
  
  validation {
    condition     = contains(["dev", "uat", "prod"], var.env)
    error_message = "env must be one of: dev, uat, prod."
  }
}

variable "account_number" {
  type        = string
  description = "Account name"
  default     = null
}

variable "prefix_company" {
  type        = string
  description = "Company prefix"
}


variable "company" {
  type        = string
  description = "Company name"
}

variable "repo_url" {
  type        = string
  description = "Repository URL."
  default     = "https://github.com/jeel-gajera-prominentpixel/terraform-best-practice"
}

### s3 ###

variable "core_bucket_versioning" {
  type        = bool
  description = "core s3 bucket versioning"
  default     = true
}

variable "bucket_name" {
  type        = string
  description = "S3 bucket name"
  default     = "terraform-state"
}

variable "s3_storage_class" {
  type = map(object({
    days          = number
    storage_class = string
  }))
  default = {
    "GLACIER" = {
      days          = 60
      storage_class = "GLACIER"
    },
    "STANDARD_IA" = {
      days          = 30
      storage_class = "STANDARD_IA"
    }
  }
}

variable "bucket_versioning" {
  type        = bool
  description = "s3 bucket versioning"
  default     = true
}

variable "s3_block_public_acls_true" {
  type        = bool
  description = "Deny public access to s3 bucket"
  default     = true
}

variable "s3_block_public_acls_false" {
  type        = bool
  description = "Allow public access to s3 bucket"
  default     = false
}

### lambda ###

variable "lambda_name" {
  type        = string
  description = "Lambda name"
  default     = "public-lambda"
}

variable "lambda_handler" {
  type        = string
  description = "Lambda handler name"
  default     = "lambda_sns_notification.lambda_handler"
}

### kms ###

variable "key_retention_in_days" {
  type        = number
  description = "After this many days the key will be deleted"
  default     = 7
}

variable "enable_key_rotation" {
  description = "Specifies whether key rotation is enabled. Defaults to `true`"
  type        = bool
  default     = true
}

variable "kms_key_description" {
  type        = string
  description = "kms key description"
  default     = "This KMS key is created with terraform public module."
}
variable "is_enabled" {
  description = "Specifies whether the key is enabled. Defaults to `true`"
  type        = bool
  default     = null
}

variable "key_usage" {
  description = "Specifies the intended use of the key. Valid values: `ENCRYPT_DECRYPT` or `SIGN_VERIFY`. Defaults to `ENCRYPT_DECRYPT`"
  type        = string
  default     = null
}
variable "policy" {
  description = "A valid policy JSON document. Although this is a key policy, not an IAM policy, an `aws_iam_policy_document`, in the form that designates a principal, can be used"
  type        = string
  default     = null
}

variable "key_owners" {
  description = "A list of IAM ARNs for those who will have full key permissions (`kms:*`)"
  type        = list(string)
  default     = []
}

variable "key_users" {
  description = "A list of IAM ARNs for [key users](https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#key-policy-default-allow-users)"
  type        = list(string)
  default     = []
}

variable "key_service_users" {
  description = "A list of IAM ARNs for [key service users](https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#key-policy-service-integration)"
  type        = list(string)
  default     = []
}

variable "kms_key_alias" {
  type        = list(any)
  description = "KMS key alias"
  default     = ["alias/kms-key-module"]
}

### cloudfront ###

variable "comment" {
  description = "Any comments you want to include about the distribution."
  type        = string
  default     = "CDN for static website"
}

variable "default_root_object" {
  description = "The object served when the root URL is requested"
  type        = string
  default     = "index.html"
}

variable "cloudfront_s3_origin_id" {
  description = "A unique identifier of s3 bucket used in cache"
  type        = string
  default     = "static-origin-id"
}

variable "bucket_arn_lambda_trigger" {
  default     = "tbp-s3-terraform-state-use1-dev"
  description = "S3 bucket name which triggers the lambda function."
}

### apigateway_v2 ###

variable "apigv2_name" {
  type        = string
  description = "Api Gateway V2 name."
  default     = "terraform-apigv2-module"
}

variable "apigv2_description" {
  type        = string
  description = "Api Gateway V2 description."
  default     = "My awesome HTTP API Gateway"
}
variable "apigv2_protocol_type" {
  type        = string
  description = "Protocol type of Api Gateway V2."
  default     = "HTTP"
}

variable "apigv2_ip_type" {
  type        = string
  description = "IP type of Api Gateway V2."
  default     = "ipv4"
}

variable "apigv2_stage_name" {
  type        = string
  description = "Stage name of Api Gateway V2."
  default     = "$default"
}
variable "apigv2_integration_type" {
  type        = string
  description = "integration type of Api Gateway V2."
  default     = "HTTP_PROXY"
}

### iam_policy ###

variable "iam_policy_name" {
  type        = string
  description = "Name of IAM policy."
  default     = "S3_list"
}

variable "iam_policy_description" {
  type        = string
  description = "Description of IAM policy."
  default     = "Allow list all buckets and its objects."
}

### iam_role ###

variable "iam_role_name" {
  type        = string
  description = "Name of IAM role."
  default     = "s3_service_role"
}

variable "iam_role_description" {
  type        = string
  description = "Description of IAM role."
  default     = "A service role for s3."
}

### DyanmoDB ###

variable "dynamodb_name" {
  type    = string
  default = "dynamodb-terraform"
}

variable "dynamodb_hash_key" {
  description = "The hash key (partition key) for the table"
  type        = string
  default     = "project_id"
}

variable "dynamodb_range_key" {
  description = "The range key (sort key) for the table"
  type        = string
  default     = "task_id"
}

variable "dynamodb_table_attributes" {
  description = "List of attribute definitions for the DynamoDB table"
  type = list(object({
    name = string
    type = string
  }))
  default = [{
    name = "project_id"
    type = "S"
    },
    {
      name = "task_id"
      type = "S"
  }]
}

variable "dynamodb_enable_ttl" {
  type    = bool
  default = true
}

variable "dynamodb_ttl_attribute_name" {
  type    = string
  default = "expiration_ts"
}

### sns ###

variable "sns_display_name" {
  type        = string
  description = "The display name for the SNS topic"
  default     = "terraform_sns"
}

variable "sns_enable_default_topic_policy" {
  type        = bool
  description = "Specifies whether to enable the default topic policy."
  default     = true
}

variable "sns_subscription_protocol" {
  type        = string
  description = "SNS subscription protocol."
  default     = "email"
}

variable "sns_subscription_email_endpoint" {
  type        = string
  description = "SNS subscription email endpoint."
  default     = "jeel.gajera@prominentpixel.com"
}