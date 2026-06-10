variable "project_name" {
  description = "Prefix used for naming AWS resources."
  type        = string
  default     = "rawfilesapp"
}

variable "environment" {
  description = "Environment label."
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region where resources are provisioned."
  type        = string
  default     = "us-east-1"
}

variable "force_destroy" {
  description = "Allow deleting S3 buckets with objects (recommended true only for dev)."
  type        = bool
  default     = false
}

variable "assume_role_service" {
  description = "Service principal that assumes role for presigned URL generation."
  type        = string
  default     = "ecs-tasks.amazonaws.com"
}

variable "cors_allowed_origins" {
  description = "Frontend/mobile origins allowed for browser-based uploads/downloads."
  type        = list(string)
  default = [
    "http://localhost:3000",
    "http://localhost:5173",
    "http://localhost:8081",
    "http://localhost:19006"
  ]
}

variable "raw_transition_days" {
  description = "Transition raw files after this many days."
  type        = number
  default     = 30
}

variable "raw_transition_storage_class" {
  description = "Target storage class for raw files."
  type        = string
  default     = "STANDARD_IA"
}

variable "raw_expiration_days" {
  description = "Optional expiration for raw files (0 disables expiration)."
  type        = number
  default     = 0
}

variable "processed_transition_days" {
  description = "Transition processed files after this many days."
  type        = number
  default     = 30
}

variable "processed_transition_storage_class" {
  description = "Target storage class for processed files."
  type        = string
  default     = "STANDARD_IA"
}

variable "processed_expiration_days" {
  description = "Optional expiration for processed files (0 disables expiration)."
  type        = number
  default     = 0
}

variable "tags" {
  description = "Tags applied to all Terraform-managed AWS resources."
  type        = map(string)
  default = {
    managed_by = "terraform"
    app        = "rawfiles"
  }
}
