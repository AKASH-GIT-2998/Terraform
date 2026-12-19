data "aws_caller_identity" "aws_account" {}

data "aws_region" "aws_region" {}

output "aws_account_output" {
#   value = data.aws_caller_identity.aws_account.id
# value = data.aws_caller_identity.aws_account.user_id
value = data.aws_caller_identity.aws_account.arn
}

output "aws_account_region" {
  value = data.aws_region.aws_region.id
}