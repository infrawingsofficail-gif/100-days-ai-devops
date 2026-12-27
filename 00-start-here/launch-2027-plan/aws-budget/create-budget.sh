#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
aws budgets create-budget \
  --account-id "$(aws sts get-caller-identity --query Account --output text)" \
  --budget file://budget.json \
  --notifications-with-subscribers file://notifications.json
echo "Budget '100-days-monthly' created. Check your email to confirm alerts."
