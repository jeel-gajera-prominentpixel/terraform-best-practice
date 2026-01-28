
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
  default     = "terraform-multi-region-infra"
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


variable "is_primary" {
  type    = bool
  default = false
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

variable "outbound_did" {
  type    = string
  default = "ff6bb58d-396c-47a8-b538-9446bc934705"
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
  default     = "lambda_function.lambda_handler"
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

variable "comment" {
  description = "Any comments you want to include about the distribution."
  type        = string
  default     = "Comment for Cloudfront"
}

variable "cloudfront_origin_id" {
    description = "A unique identifier of s3 bucket used in cache"
  type        = string
  default     = "s3-origin-id"
}