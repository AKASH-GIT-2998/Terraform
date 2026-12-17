resource "random_id" "bucket-suffix" {
  byte_length = 3
}

resource "aws_s3_bucket" "bucket-17-12" {
  bucket = "bucket-${random_id.bucket-suffix.hex}"
}