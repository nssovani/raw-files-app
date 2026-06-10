module "photo_storage" {
  source = "../../modules/photo_storage"

  project_name                       = var.project_name
  environment                        = var.environment
  force_destroy                      = var.force_destroy
  cors_allowed_origins               = var.cors_allowed_origins
  raw_transition_days                = var.raw_transition_days
  raw_transition_storage_class       = var.raw_transition_storage_class
  raw_expiration_days                = var.raw_expiration_days
  processed_transition_days          = var.processed_transition_days
  processed_transition_storage_class = var.processed_transition_storage_class
  processed_expiration_days          = var.processed_expiration_days
  tags                               = var.tags
}

module "uploader_identity" {
  source = "../../modules/app_uploader_identity"

  project_name         = var.project_name
  environment          = var.environment
  assume_role_service  = var.assume_role_service
  raw_bucket_arn       = module.photo_storage.raw_bucket_arn
  processed_bucket_arn = module.photo_storage.processed_bucket_arn
  tags                 = var.tags
}
