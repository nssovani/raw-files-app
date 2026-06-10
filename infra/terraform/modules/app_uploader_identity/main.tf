locals {
  common_tags = merge(var.tags, {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
  })
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = [var.assume_role_service]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "presign_api" {
  name               = "${var.project_name}-${var.environment}-presign-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
  tags               = local.common_tags
}

data "aws_iam_policy_document" "s3_access" {
  statement {
    sid    = "BucketList"
    effect = "Allow"
    actions = [
      "s3:ListBucket"
    ]
    resources = [
      var.raw_bucket_arn,
      var.processed_bucket_arn
    ]
  }

  statement {
    sid    = "ObjectReadWrite"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
      "s3:AbortMultipartUpload",
      "s3:ListBucketMultipartUploads",
      "s3:ListMultipartUploadParts"
    ]
    resources = [
      "${var.raw_bucket_arn}/*",
      "${var.processed_bucket_arn}/*"
    ]
  }
}

resource "aws_iam_policy" "s3_access" {
  name        = "${var.project_name}-${var.environment}-photo-storage-access"
  description = "Access policy used by the API service to create presigned upload/download URLs."
  policy      = data.aws_iam_policy_document.s3_access.json
  tags        = local.common_tags
}

resource "aws_iam_role_policy_attachment" "s3_access" {
  role       = aws_iam_role.presign_api.name
  policy_arn = aws_iam_policy.s3_access.arn
}
