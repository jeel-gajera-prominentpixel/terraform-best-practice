data "aws_connect_instance" "amazon_connect" {
  instance_alias = "digiclarity-training"
}

data "aws_s3_bucket" "terraform_multi_region_infra_bucket" {
  bucket = "jg-s3-terraform-multi-region-infra-usw2-dev"
}