output "raw_bucket_name" {
  description = "Bucket for RAW photo uploads."
  value       = module.photo_storage.raw_bucket_name
}

output "processed_bucket_name" {
  description = "Bucket for processed photos and sidecar metadata."
  value       = module.photo_storage.processed_bucket_name
}

output "presign_role_arn" {
  description = "Role for API to issue upload/download presigned URLs."
  value       = module.uploader_identity.presign_role_arn
}
