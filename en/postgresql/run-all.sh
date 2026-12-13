#!/usr/bin/env bash
# Runs every lesson in order. Usage: ./run-all.sh [user]
set -e
USER_NAME="${1:-postgres}"
cd "$(dirname "$0")"
for f in [0-9][0-9]-*/lesson.sql; do
  echo "=== $f"
  psql -U "$USER_NAME" -v ON_ERROR_STOP=1 -q -f "$f"
done
