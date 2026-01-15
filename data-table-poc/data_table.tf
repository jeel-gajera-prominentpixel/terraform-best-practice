module "data_table_stack" {
  count        = var.is_primary ? 1 : 0
  source       = "git@github.com:Clover-Health-1/ccaas-terraform-modules-wrapper.git//terraform-aws-cloudformation-wrapper?ref=main"
  name         = "${var.company_prefix}-${var.lob}-data-table"
  template_url = "https://${var.company_prefix}-s3-cfn-stack-templates-${local.region_prefix}-${var.env}.s3.${var.region}.amazonaws.com/${var.lob}/${local.region_prefix}/data-table/data-table-${local.file_hash_map["data-table.yaml"]}.yaml"
  parameters = {
    pConnectInstanceArn = data.aws_connect_instance.amazon_connect.arn
    pLOB                = var.lob
  }
  depends_on = [module.s3_cfn_objects]
}

