provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-bucket-ritesh-07"
  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}