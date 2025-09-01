provider "aws" {
  region  = var.region
  profile = "jeel_gajera"
}

terraform {
  backend "s3" {
    bucket         = "tbp-s3-terraform-state-use1-dev-core"
    key            = "us-east-1/terraform-best-practice/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "tbp-dyndb-tf-state-use1-dev"
  }
}
