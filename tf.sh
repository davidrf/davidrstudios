#!/bin/bash
# Run Terraform with the AWS SSO profile in $AWS_PROFILE.
# Log in first with `aws sso login --profile $AWS_PROFILE` (the `login-aws` shell function).
set -euo pipefail

: "${AWS_PROFILE:?AWS_PROFILE is not set. Please export it before running this script.}"

if ! aws sts get-caller-identity >/dev/null 2>&1; then
  echo "No valid AWS session for profile '$AWS_PROFILE'. Run: aws sso login --profile $AWS_PROFILE" >&2
  exit 1
fi

exec terraform -chdir=infra "$@"
