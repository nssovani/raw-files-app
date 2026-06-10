variable "project_name" {
  description = "Project identifier used in IAM role/policy names."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

variable "assume_role_service" {
  description = "AWS service principal that can assume the presign role."
  type        = string
  default     = "ecs-tasks.amazonaws.com"
}

variable "raw_bucket_arn" {
  description = "ARN of raw images bucket."
  type        = string
}

variable "processed_bucket_arn" {
  description = "ARN of processed images bucket."
  type        = string
}

variable "tags" {
  description = "Tags for IAM resources."
  type        = map(string)
  default     = {}
}
