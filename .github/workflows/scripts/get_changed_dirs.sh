#!/usr/bin/env bash
set -euo pipefail

SOURCE_BRANCH=$1
TARGET_BRANCH=$2

git fetch origin "$TARGET_BRANCH" "$SOURCE_BRANCH" >/dev/null 2>&1

CHANGED_DIRS=$(git diff --name-only origin/"$TARGET_BRANCH"..origin/"$SOURCE_BRANCH" \
  | grep -E '.*\.(tf|hcl)$' \
  | xargs -I{} dirname {} \
  | sort -u | tr '\n' ' ')

echo "changed_dirs=${CHANGED_DIRS}"
