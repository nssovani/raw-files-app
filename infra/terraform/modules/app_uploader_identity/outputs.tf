output "presign_role_name" {
  description = "IAM role name for API presigned URL generation."
  value       = aws_iam_role.presign_api.name
}

output "presign_role_arn" {
  description = "IAM role ARN for API presigned URL generation."
  value       = aws_iam_role.presign_api.arn
}

output "s3_access_policy_arn" {
  description = "IAM policy ARN granting controlled access to both buckets."
  value       = aws_iam_policy.s3_access.arn
}
