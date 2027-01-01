#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${1:?Usage: $0 <PROJECT_ID> <REGION> <BUCKET_NAME>}"
REGION="${2:?Usage: $0 <PROJECT_ID> <REGION> <BUCKET_NAME>}"
BUCKET_NAME="${3:?Usage: $0 <PROJECT_ID> <REGION> <BUCKET_NAME>}"

bq mk --connection \
  --location="${REGION}" \
  --project_id="${PROJECT_ID}" \
  --connection_type=CLOUD_RESOURCE \
  onnx_conn

SERVICE_ACCOUNT=$(bq show --connection --format=json "${PROJECT_ID}.${REGION}.onnx_conn" | python3 -c "import sys, json; print(json.load(sys.stdin)['cloudResource']['serviceAccountId'])")
echo "Service Account: ${SERVICE_ACCOUNT}"

gcloud storage buckets add-iam-policy-binding "gs://${BUCKET_NAME}" \
  --member="serviceAccount:${SERVICE_ACCOUNT}" \
  --role="roles/storage.objectAdmin"
