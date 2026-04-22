data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/../lambda/hpk_receipt_audit.py"
  output_path = "${path.module}/hpk_receipt_audit.zip"
}

resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/${var.project_name}-${var.environment}-receipt-processor"
  retention_in_days = 14
}

resource "aws_lambda_function" "hpk_receipt_audit" {
  function_name = "${var.project_name}-${var.environment}-receipt-processor"
  role          = aws_iam_role.lambda_exec_role.arn
  handler       = "hpk_receipt_audit.lambda_handler"
  runtime       = "python3.12"
  filename      = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  timeout       = 60
  memory_size   = 256

  environment {
    variables = {
      DYNAMODB_TABLE     = aws_dynamodb_table.receipts.name
      SES_SENDER_EMAIL   = var.ses_sender_email
      SES_RECIPIENT_EMAIL = var.ses_recipient_email
    }
  }

  depends_on = [
    aws_cloudwatch_log_group.lambda_logs
  ]

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}

resource "aws_lambda_permission" "allow_s3_invoke" {
  statement_id  = "AllowExecutionFromS3"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.hpk_receipt_audit.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.receipts.arn
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket = aws_s3_bucket.receipts.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.hpk_receipt_audit.arn
    events              = ["s3:ObjectCreated:*"]
  }

  depends_on = [
    aws_lambda_permission.allow_s3_invoke
  ]
}