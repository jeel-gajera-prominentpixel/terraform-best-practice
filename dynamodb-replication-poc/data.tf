data "aws_connect_instance" "amazon_connect" {
  count = var.is_primary ? 1 : 0
  instance_alias = "digiclarity-training"
}