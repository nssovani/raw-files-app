output "raw_bucket_name" {
  description = "S3 bucket name for raw images."
  value       = aws_s3_bucket.raw.bucket
}

output "raw_bucket_arn" {
  description = "S3 bucket ARN for raw images."
  value       = aws_s3_bucket.raw.arn
}

output "processed_bucket_name" {
  description = "S3 bucket name for processed images."
  value       = aws_s3_bucket.processed.bucket
}

output "processed_bucket_arn" {
  description = "S3 bucket ARN for processed images."
  value       = aws_s3_bucket.processed.arn
}
