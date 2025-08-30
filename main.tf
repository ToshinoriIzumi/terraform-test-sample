provider "aws" {
    region = "ap-northeast-1"
}

variable "bucket_prefix" {
    type = string
}

resource "aws_s3_bucket" "bucket" {
    bucket = "${var.bucket_prefix}-bucket-izumi-sample"
}

output "bucket_name" {
    value = aws_s3_bucket.bucket.bucket
}