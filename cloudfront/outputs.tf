output "cloudfront_distribution_id" {
  value = try(module.cloudfront[0].cloudfront_distribution_id, null)
}
output "cloudfront_distribution_arn" {
  value = try(module.cloudfront[0].cloudfront_distribution_arn, null)
}
output "cloudfront_distribution_OAC_id" {
  value = try(values(module.cloudfront[0].cloudfront_origin_access_controls)[0].id, null)
}
