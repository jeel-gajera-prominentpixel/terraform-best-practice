provider "aws" {
  region = var.region
  /*  profile = "jeel_gajera" */
}

terraform {
  backend "s3" {}
}
