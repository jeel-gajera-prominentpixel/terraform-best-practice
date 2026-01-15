
output "connect_instance_arn" {
  description = "ARN of the Trainee Connect Instance"
  value = data.aws_connect_instance.amazon_connect.arn
}

output "season_date_range_data_table_arn" {
  value = try(module.data_table_stack[0].outputs["oSeasonDateRangeDataTableArn"],"")
}