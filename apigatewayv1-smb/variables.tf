variable "source_git" {
  type = string
  default = "jeel-gajera-prominentpixel"
}
variable "repo_name" {
  type = string
  default = "ccaas-terraform-module.git"
}
variable "source_git" {
  type = string
  default = "jeel-gajera-prominentpixel"
}

variable "git_module_ref" {
  type = string
  default = "develop"
}

variable "region" {
  type        = string
  description = "AWS Region"
}
variable "env" {
  type        = string
  description = "environment type"
  
  validation {
    condition     = contains(["dev", "uat", "prd"], var.env)
    error_message = "env must be one of: dev, uat, prd."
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

variable "is_primary" {
  type = bool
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

variable "enabled" {
  description = "Whether the distribution is enabled to accept end user requests for content."
  type        = bool
  default     = true
}

variable "default_root_object" {
  description = "The object that you want CloudFront to return (for example, index.html) when an end user requests the root URL."
  type        = string
  default     = "index.html"
}

variable "comment" {
  description = "Any comments you want to include about the distribution."
  type        = string
  default     = "This cloudfront is for testing purpose only."
}

variable "cloudfront_origin_id" {
    description = "A unique identifier of s3 bucket used in cache"
  type        = string
  default     = "CloverHealth-cloudfront-origin"
}
variable "cloudfront_distribution_name" {
    description = "A unique identifier cloudfront"
  type        = string
  default     = "CloverHealth Distribution for agent workspace"
}

variable "is_ipv6_enabled" {
  description = "Whether the IPv6 is enabled for the distribution."
  type        = bool
  default     = true
}

variable "lambda_name" {
  type        = string
  description = "Lambda name"
  default     = "apigatewayv1-test-smb-module"
}

variable "stage_name" {
  description = "stage_name"
  type        = string
  default = "default"
}