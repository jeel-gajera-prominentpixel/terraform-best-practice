output "bucket-arn" {
  value = module.s3-bucket.s3_bucket_arn
}
output "bucket-id" {
  value = module.s3-bucket.s3_bucket_id
}



output "core-bucket-arn" {
  value = module.s3-bucket-core.s3_bucket_arn
}
output "core-bucket-id" {
  value = module.s3-bucket-core.s3_bucket_id
}
