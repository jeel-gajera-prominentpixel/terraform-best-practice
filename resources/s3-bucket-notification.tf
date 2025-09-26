module "s3_bucket_notification" {
  source = "git@github.com:jeel-gajera-prominentpixel/terraform-modules.git//terraform-aws-s3-bucket//modules/notification?ref=v1.0.0"

  bucket = local.website_bucket_name
  lambda_notifications = {
    example_lambda = {
      function_arn  = module.lambda_function.lambda_function_arn
      function_name = module.lambda_function.lambda_function_name
      events        = ["s3:ObjectCreated:*", "s3:ObjectRemoved:*"]
      filter_prefix = "uploads/"
    }
  }

}