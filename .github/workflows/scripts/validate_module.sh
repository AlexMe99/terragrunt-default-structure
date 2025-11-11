#!/usr/bin/env bash
set -euo pipefail

DIR=$1
cd "$DIR"

echo "🔍 Validating module in: $DIR"

# OpenTofu validation
tofu fmt -check -diff
tofu validate

# Terragrunt validation
terragrunt hclfmt --check
terragrunt validate
