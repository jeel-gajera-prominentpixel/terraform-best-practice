
variable "region" {
  type        = string
  description = "AWS Region"
}
variable "env" {
  type        = string
  description = "environment type"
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

variable "bucket_name" {
  type        = string
  description = "S3 bucket name"
  default     = "terraform-state"
}

variable "core_bucket_versioning" {
  type        = bool
  description = "core s3 bucket versioning"
  default     = true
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
  type = bool
  description = "Deny public access to s3 bucket"
  default = true
}

variable "s3_block_public_acls_false" {
  type = bool
  description = "Allow public access to s3 bucket"
  default = false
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
  type = number
  description = "After this many days the key will be deleted"
  default = 7
}

variable "enable_key_rotation" {
  description = "Specifies whether key rotation is enabled. Defaults to `true`"
  type        = bool
  default     = true
}

variable "kms_key_description" {
  type = string
  description = "kms key description"
  default = "This KMS key is created with terraform public module."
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
  type = list
  description = "KMS key alias"
  default = ["alias/kms-key-module"]
}

### cloudfront ###

variable "comment" {
  description = "Any comments you want to include about the distribution."
  type        = string
  default     = "CDN for static website"
}

variable "default_root_object" {
  description = "The object served when the root URL is requested"
  type = string
  default="index.html"
}

variable "cloudfront_s3_origin_id" {
  description = "A unique identifier of s3 bucket used in cache"
  type = string
  default="static-origin-id"
}

variable "bucket_arn_lambda_trigger" {
  default = "tbp-s3-terraform-state-use1-dev"
  description = "S3 bucket name which triggers the lambda function."
}