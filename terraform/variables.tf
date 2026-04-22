variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "receipt-processing"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "dynamodb_table_name" {
  description = "DynamoDB table name for receipts"
  type        = string
  default     = "Receipts"
}

variable "ses_sender_email" {
  description = "Verified SES sender email"
  type        = string
}

variable "ses_recipient_email" {
  description = "Recipient email for notifications"
  type        = string
}