provider "aws" {
  region = var.region
  /*  profile = "jeel_gajera" */
  access_key = "AKIAXJKFZH5UT4DZDJ76"
  secret_key = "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"
}

terraform {
  backend "s3" {}
}
