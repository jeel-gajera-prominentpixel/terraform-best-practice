provider "aws" {
  region  = var.region
  # profile = "jeel"

}

terraform {
  backend "s3" {
    

  }
}
