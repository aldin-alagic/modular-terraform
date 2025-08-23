terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "eu-central-1"
}

resource "aws_s3_bucket" "sample-modular-terraform-state" {
  bucket = "sample-modular-terraform-state"
}

resource "aws_dynamodb_table" "sample-modular-terraform-state_lock_table" {
  name         = "sample-modular-terraform-state_lock_table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"
  table_class = "STANDARD_INFREQUENT_ACCESS"

  attribute {
    name = "LockID"
    type = "S"
  }
}