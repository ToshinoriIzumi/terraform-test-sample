variables {
  bucket_prefix = "test"
}

run "valid_string_concat" {
    command = plan
    assert {
        condition = aws_s3_bucket.bucket.bucket == "test-bucket-izumi-sample"
        error_message = "S3 bucket name did not match expected"
    }
}
