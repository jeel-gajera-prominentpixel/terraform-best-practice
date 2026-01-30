data "aws_connect_instance" "amazon_connect" {
  instance_alias = "digiclarity-training"
}

data "aws_s3_bucket" "terraform_multi_region_infra_bucket" {
  provider = aws.secondary_region
  bucket = "jg-s3-terraform-multi-region-infra-usw2-dev"
}
data "aws_s3_bucket" "cfn_bucket" {
  bucket = "jg-s3-cfn-stack-templates-use1-dev"
}