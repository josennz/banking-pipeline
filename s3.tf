resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "main" {
  bucket        = "${var.project_name}-${random_id.suffix.hex}"
  force_destroy = true
}