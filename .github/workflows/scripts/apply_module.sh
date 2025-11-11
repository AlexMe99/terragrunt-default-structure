#!/usr/bin/env bash
set -euo pipefail

DIR=$1
cd "$DIR"

echo "🚀 Applying plan in: $DIR"

terragrunt apply "tfplan.binary"
