# module "dynamodb_table" {
#   source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-dynamodb-table?ref=v1.0.0"

#   name = "${var.prefix_company}-dyndb-${var.dynamodb_name}-${local.prefix_region_map[var.region]}-${var.env}"

#   hash_key  = var.dynamodb_hash_key
#   range_key = var.dynamodb_range_key

#   attributes         = var.dynamodb_table_attributes
#   ttl_enabled        = var.dynamodb_enable_ttl
#   ttl_attribute_name = var.dynamodb_ttl_attribute_name

#   tags = local.tags
# }

# module "dynamodb_table_global" {
#   source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-dynamodb-table?ref=v1.0.0"

#   name = "${var.prefix_company}-dyndb-${var.dynamodb_name}-${var.env}"

#   hash_key  = var.dynamodb_hash_key
#   range_key = var.dynamodb_range_key

#   attributes         = var.dynamodb_table_attributes
#   ttl_enabled        = var.dynamodb_enable_ttl
#   ttl_attribute_name = var.dynamodb_ttl_attribute_name

#   tags = local.tags
# }
