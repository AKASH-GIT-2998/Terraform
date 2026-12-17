terraform {
  required_version = "~> 1.7"
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
    }
  }
}

resource "aws_s3_bucket" "eu-west-1" {
    bucket = "sample-bucket-17-12-0001"
}

resource "aws_s3_bucket" "us-east" {
    bucket = "sample-bucket-17-12-0002"
    provider = aws.us-east
}