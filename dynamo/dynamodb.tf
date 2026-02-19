
module "connect_config_dynamodb" {
  create_table                       = var.is_primary ? true : false
  source                             = "git::https://github.com/jeel-gajera-prominentpixel/ccaas-terraform-module.git//terraform-aws-dynamodb-table-wrapper?ref=develop"
  name                               = format("%s-dydb-test-replication-protection-%s-%s", var.prefix_company, local.region_prefix, var.env)
  billing_mode                       = "PAY_PER_REQUEST"
  deletion_protection_enabled        = true
  hash_key                           = "id"
  range_key                          = null
  read_capacity                      = 0
  restore_date_time                  = null
  restore_source_name                = null
  restore_source_table_arn           = null
  restore_to_latest_time             = null
  stream_enabled                     = true
  stream_view_type                   = "NEW_AND_OLD_IMAGES"
  table_class                        = "STANDARD"
  write_capacity                     = 0
  server_side_encryption_enabled     = false
  attributes = [{
    name = "id"
    type = "S"
  }]
  # replica_regions = var.is_primary ? [
  #   {
  #     region_name                   = "us-west-2"
  #     propagate_tags                = true
  #     point_in_time_recovery        = true
  #     deletion_protection_enabled   = false
  #   }
  # ] : []
  point_in_time_recovery_enabled        = true
  point_in_time_recovery_period_in_days = 7
  ttl_attribute_name                    = null
  ttl_enabled                           = false
  tags                                  = local.tags
}