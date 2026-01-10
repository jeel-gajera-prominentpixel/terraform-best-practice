provider "aws" {
  region  = var.region
   assume_role {
    role_arn = "arn:aws:iam::501046919017:role/jg-iam-github-oidc-dev-role"
  }
  
}

terraform {
  backend "s3" {
    

  }
}

provider "awscc" {
  region = var.region

  assume_role = {
    role_arn = "arn:aws:iam::501046919017:role/jg-iam-github-oidc-dev-role"
  }
}

# Primary: us-east-1
provider "aws" {
  alias  = "primary_region"
  region = "us-east-1"

  assume_role {
    role_arn = "arn:aws:iam::501046919017:role/jg-iam-github-oidc-dev-role"
  }
}

# Secondary: us-west-2
provider "aws" {
  alias  = "secondary_region"
  region = "us-west-2"

  assume_role {
    role_arn = "arn:aws:iam::501046919017:role/jg-iam-github-oidc-dev-role"
  }
}

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

# provider "aws" {
#   region = "us-east-1"
# }