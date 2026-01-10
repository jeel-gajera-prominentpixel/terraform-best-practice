data "aws_connect_instance" "amazon_connect" {
  instance_alias = "digiclarity-training"
}

data "aws_iam_policy" "create_eventbridge_lambda_additional_policy" {
  name       = "${var.prefix_company}-iam-create-eventbridge-lambda-policy-${var.env}"
  depends_on = [module.create_eventbridge_lambda_additional_policy]
}

data "aws_iam_policy_document" "eventbridge_create_lambda_additional_permissions" {
  statement {
    sid       = "AllowSomeOperations"
    effect    = "Allow"
    resources = ["*"]
    actions = [
      "ecr:*",
      "states:*",
      "acm:*",
      "lambda:*",
      "cloudfront:*",
      "apigateway:*",
      "ssm:*",
      "s3:*",
      "events:*",
      "route53domains:*",
      "route53:*",
      "sts:*",
      "logs:*",
      "tag:*",
      "dynamodb:*",
      "cloudtrail:*",
      "kms:*",
      "iam:*",
      "ec2:*",
      "connect:*",
      "ds:*",
      "cloudformation:*",
      "lex:*"
    ]
  }
}