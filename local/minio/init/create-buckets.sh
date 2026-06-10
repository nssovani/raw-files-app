#!/bin/sh
set -eu

MINIO_ALIAS="${MINIO_ALIAS:-local}"
MINIO_ENDPOINT="${MINIO_ENDPOINT:-http://minio:9000}"

until mc alias set "${MINIO_ALIAS}" "${MINIO_ENDPOINT}" "${MINIO_ROOT_USER}" "${MINIO_ROOT_PASSWORD}" >/dev/null 2>&1; do
  echo "Waiting for MinIO..."
  sleep 2
done

mc mb --ignore-existing "${MINIO_ALIAS}/${RAW_BUCKET}"
mc mb --ignore-existing "${MINIO_ALIAS}/${PROCESSED_BUCKET}"
mc anonymous set private "${MINIO_ALIAS}/${RAW_BUCKET}"
mc anonymous set private "${MINIO_ALIAS}/${PROCESSED_BUCKET}"

echo "MinIO buckets are ready:"
echo " - ${RAW_BUCKET}"
echo " - ${PROCESSED_BUCKET}"
