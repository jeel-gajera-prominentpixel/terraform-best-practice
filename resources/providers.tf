provider "aws" {
  region  = var.region
  profile = "jeel"

}

# terraform {
#   backend "s3" {
#     bucket       = "jg-s3-terraform-state-use1-dev-core"
#     key          = "us-east-1/terraform-best-practice/terraform.tfstate"
#     region       = "us-east-1"
#     # use_lockfile = true
#     encrypt      = true
#   }
# }
