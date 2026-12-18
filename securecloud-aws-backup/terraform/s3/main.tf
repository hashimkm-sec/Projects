terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-2"
}

# Existing S3 bucket name supplied externally
variable "bucket_name" {
  description = "Name of the existing SecureCloud S3 bucket"
  type        = string
}

# Existing S3 bucket
resource "aws_s3_bucket" "securecloud" {
  bucket        = var.bucket_name
  force_destroy = false
}

# S3 versioning
resource "aws_s3_bucket_versioning" "securecloud" {
  bucket = aws_s3_bucket.securecloud.id

  versioning_configuration {
    status     = "Enabled"
    mfa_delete = "Disabled"
  }
}

# S3 server-side encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "securecloud" {
  bucket = aws_s3_bucket.securecloud.id

  rule {
    bucket_key_enabled = true

    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Block all public access
resource "aws_s3_bucket_public_access_block" "securecloud" {
  bucket = aws_s3_bucket.securecloud.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

# Enforce bucket-owner ownership
resource "aws_s3_bucket_ownership_controls" "securecloud" {
  bucket = aws_s3_bucket.securecloud.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}
