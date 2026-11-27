provider "aws" {
  region = "us-west-2"
}

# import {
#   to = aws_s3_bucket.my_bucket
#   id = "my-terraform-ritesh-bucket"
# }

resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-terraform-ritesh-bucket"
}

resource "aws_s3_bucket_versioning" "my_bucket" {
  bucket = aws_s3_bucket.my_bucket.id

  versioning_configuration {
    status = "Enabled"
  }

}

resource "aws_s3_bucket_public_access_block" "my_bucket" {
  bucket                  = aws_s3_bucket.my_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_object" "my_object" {
  for_each = toset(["jadu.txt", "file1.txt"])
  bucket   = aws_s3_bucket.my_bucket.bucket
  key      = each.key
  source   = each.value
}

