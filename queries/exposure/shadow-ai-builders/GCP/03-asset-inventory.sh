#!/usr/bin/env bash
# Read-only inventory | set ORG_ID first
# ATT&CK: T1580, T1190 | OWASP LLM: LLM02, LLM06
ORG_ID="${ORG_ID:?set ORG_ID}"
gcloud asset search-all-iam-policies \
  --scope="organizations/${ORG_ID}" \
  --query="policy:allUsers"
gcloud asset search-all-resources \
  --scope="organizations/${ORG_ID}" \
  --asset-types="run.googleapis.com/Service"
