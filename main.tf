resource "aws_s3_bucket" "test" {
  provider = aws.dev
  bucket = "test-terraform-bucket89782683"
}