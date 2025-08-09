#!/usr/bin/env bash
set -euo pipefail

# Usage: ./scripts/deploy_local.sh
# Expects AWS CLI configured locally or AWS env vars set.

terraform init
terraform plan -out=tfplan
terraform apply tfplan
