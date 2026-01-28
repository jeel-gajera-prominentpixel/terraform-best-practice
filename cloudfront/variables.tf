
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
variable "cloudfront_distribution_name" {
    description = "A unique identifier cloudfront"
  type        = string
  default     = "CloverHealth Distribution"
}

variable "is_ipv6_enabled" {
  description = "Whether the IPv6 is enabled for the distribution."
  type        = bool
  default     = true
}