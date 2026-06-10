variable "project_name" {
  description = "Project identifier used as a prefix for resource names."
  type        = string
}

variable "environment" {
  description = "Deployment environment, e.g. dev/staging/prod."
  type        = string
}

variable "force_destroy" {
  description = "Allow Terraform to destroy buckets with objects in non-production environments."
  type        = bool
  default     = false
}

variable "raw_bucket_name_override" {
  description = "Optional explicit name for the raw images bucket."
  type        = string
  default     = null
}

variable "processed_bucket_name_override" {
  description = "Optional explicit name for the processed images bucket."
  type        = string
  default     = null
}

variable "cors_allowed_origins" {
  description = "Origins allowed to upload/download images directly via pre-signed requests."
  type        = list(string)
}

variable "cors_allowed_methods" {
  description = "Allowed HTTP methods for CORS."
  type        = list(string)
  default     = ["GET", "HEAD", "PUT", "POST", "DELETE"]
}

variable "cors_allowed_headers" {
  description = "Allowed request headers for CORS."
  type        = list(string)
  default     = ["*"]
}

variable "cors_expose_headers" {
  description = "Response headers exposed to clients."
  type        = list(string)
  default     = ["ETag", "x-amz-request-id", "x-amz-version-id"]
}

variable "cors_max_age_seconds" {
  description = "How long browsers cache CORS preflight responses."
  type        = number
  default     = 3600
}

variable "raw_transition_days" {
  description = "Days before moving raw files to a cheaper class."
  type        = number
  default     = 30
  validation {
    condition     = var.raw_transition_days > 0
    error_message = "raw_transition_days must be greater than 0."
  }
}

variable "raw_transition_storage_class" {
  description = "Target storage class for raw files transition."
  type        = string
  default     = "STANDARD_IA"
}

variable "raw_expiration_days" {
  description = "Optional expiration for raw files (0 means keep indefinitely)."
  type        = number
  default     = 0
}

variable "processed_transition_days" {
  description = "Days before moving processed files to a cheaper class."
  type        = number
  default     = 30
  validation {
    condition     = var.processed_transition_days > 0
    error_message = "processed_transition_days must be greater than 0."
  }
}

variable "processed_transition_storage_class" {
  description = "Target storage class for processed files transition."
  type        = string
  default     = "STANDARD_IA"
}

variable "processed_expiration_days" {
  description = "Optional expiration for processed files (0 means keep indefinitely)."
  type        = number
  default     = 0
}

variable "tags" {
  description = "Additional tags to apply to resources."
  type        = map(string)
  default     = {}
}
