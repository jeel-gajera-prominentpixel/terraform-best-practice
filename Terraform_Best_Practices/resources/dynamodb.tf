module "dynamodb_table" {
  source  = "terraform-aws-modules/dynamodb-table/aws"
  version = "3.3.0"

  name = "${var.prefix_company}-dyndb-${var.dynamodb_name}-${local.prefix_region_map[var.region]}-${var.env}"

  hash_key  = "project_id"
  range_key = "task_id"

  attributes = [
    {
      name = "project_id"
      type = "S"
    },
    {
      name = "task_id"
      type = "S"
    }
  ]
  ttl_enabled        = true
  ttl_attribute_name = "expiration_ts"

  tags = local.tags
}
