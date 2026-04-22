output "dynamodb_table_name" {
  value = aws_dynamodb_table.receipts.name
}

output "dynamodb_table_arn" {
  value = aws_dynamodb_table.receipts.arn
}

output "receipt_bucket_name" {
  value = aws_s3_bucket.receipts.bucket
}

output "lambda_function_name" {
  value = aws_lambda_function.hpk_receipt_audit.function_name
}

output "lambda_role_name" {
  value = aws_iam_role.lambda_exec_role.name
}