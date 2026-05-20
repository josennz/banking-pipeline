output "bucket_name" {
  value = aws_s3_bucket.main.bucket
}

output "state_machine_arn" {
  value = aws_sfn_state_machine.pipeline.arn
}