# RawFilesApp
Field-ready storage platform for wildlife photographers to upload/download RAW and processed image assets from mobile devices (iOS/iPadOS/Android) and desktop web/laptop clients.

## Phase-first roadmap
1. Infrastructure as code (Terraform + AWS S3/IAM) ✅ scaffolded in this commit
2. Local-first platform (Docker + MinIO + PostgreSQL) ✅ scaffolded in this commit
3. Frontend web app (React) ⏭
4. Mobile/client apps (React Native and Apple-focused app shell for iOS/iPadOS/macOS) ⏭

## What is included now
- Terraform modules for:
  - `raw` and `processed` S3 buckets with versioning, encryption, CORS, and lifecycle tiering
  - IAM role + policy for a backend API that will generate presigned upload/download URLs
- Development environment stack under `infra/terraform/environments/dev`
- Local Docker stack with MinIO + PostgreSQL and automatic bucket creation

## Repository layout
- `infra/terraform/modules/photo_storage`: S3 storage primitives
- `infra/terraform/modules/app_uploader_identity`: IAM role/policy for storage access
- `infra/terraform/environments/dev`: composable dev environment for AWS
- `local/minio/init/create-buckets.sh`: MinIO bucket bootstrap script
- `docker-compose.yml`: local MinIO + PostgreSQL runtime

## Local development bootstrap
1. Create env file:
   - `cp .env.example .env`
2. Start local stack:
   - `docker compose up -d`
3. Verify local services:
   - PostgreSQL: `localhost:${POSTGRES_PORT}` (from `.env`)
   - MinIO API: `http://localhost:${MINIO_API_PORT}`
   - MinIO Console: `http://localhost:${MINIO_CONSOLE_PORT}`
4. Default local buckets (created automatically):
   - `${RAW_BUCKET}`
   - `${PROCESSED_BUCKET}`

## Terraform usage (AWS)
1. Ensure AWS credentials are available (for example via `AWS_PROFILE`).
2. Move into env folder:
   - `cd infra/terraform/environments/dev`
3. Create vars file:
   - `cp terraform.tfvars.example terraform.tfvars`
4. Initialize and plan:
   - `terraform init`
   - `terraform plan`
5. Apply:
   - `terraform apply`

## Why this setup fits your workflow
- S3 bucket separation keeps RAW and processed assets independently managed.
- CORS and IAM are prepared for presigned URL flows (ideal for field uploads from mobile/web).
- MinIO mirrors S3 semantics locally so upload/download logic can be developed and tested before cloud deployment.
- PostgreSQL is ready for image catalog metadata, EXIF indexing, and XMP metadata references.

## Next implementation target
Backend API service for:
- creating presigned upload/download URLs
- writing image/session metadata to PostgreSQL
- handling RAW + processed + XMP linkage at object and record level
