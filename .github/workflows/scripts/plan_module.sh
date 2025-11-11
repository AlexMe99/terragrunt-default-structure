#!/usr/bin/env bash
set -euo pipefail

DIR=$1
cd "$DIR"

echo "🧭 Running plan in: $DIR"

terragrunt plan -out=tfplan.binary
terragrunt show -no-color tfplan.binary > tfplan.txt
