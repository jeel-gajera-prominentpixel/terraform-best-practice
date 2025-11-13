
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