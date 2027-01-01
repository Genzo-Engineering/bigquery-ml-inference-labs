#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${1:?Usage: $0 <PROJECT_ID> <USER_EMAIL>}"
USER_EMAIL="${2:?Usage: $0 <PROJECT_ID> <USER_EMAIL>}"

gcloud services enable cloudaicompanion.googleapis.com --project "${PROJECT_ID}"
gcloud services enable aiplatform.googleapis.com --project "${PROJECT_ID}"

gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
  --member="user:${USER_EMAIL}" \
  --role="roles/cloudaicompanion.user" \
  --condition=None

gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
  --member="user:${USER_EMAIL}" \
  --role="roles/serviceusage.serviceUsageViewer" \
  --condition=None
