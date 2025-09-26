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
