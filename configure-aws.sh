#!/bin/bash

# Script: configure-aws.sh
# Usage: ./configure-aws.sh credentials.txt <aws-region> <output-format>
# Example: ./configure-aws.sh credentials.txt us-east-1 json

set -euo pipefail

TXT_FILE="$1"
REGION="${2:-us-east-1}"
OUTPUT="${3:-json}"

# Remove any existing AWS CLI config
echo "Removing existing AWS CLI credentials..."
rm -rf ~/.aws

# Extract keys from the .txt file
ACCESS_KEY=$(grep -i "AWS Access Key" "$TXT_FILE" | cut -d':' -f2 | xargs)
SECRET_KEY=$(grep -i "AWS Secret Key" "$TXT_FILE" | cut -d':' -f2 | xargs)

if [[ -z "$ACCESS_KEY" || -z "$SECRET_KEY" ]]; then
  echo "Error: Failed to extract keys from $TXT_FILE"
  exit 1
fi

# Configure AWS CLI
aws configure set aws_access_key_id "$ACCESS_KEY"
aws configure set aws_secret_access_key "$SECRET_KEY"
aws configure set region "$REGION"
aws configure set output "$OUTPUT"

echo "AWS CLI configured successfully!"
aws sts get-caller-identity

