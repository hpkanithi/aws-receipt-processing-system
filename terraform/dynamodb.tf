resource "aws_dynamodb_table" "receipts" {
  name         = var.dynamodb_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "receipt_id"

  attribute {
    name = "receipt_id"
    type = "S"
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-receipts"
    Environment = var.environment
    Project     = var.project_name
  }
}