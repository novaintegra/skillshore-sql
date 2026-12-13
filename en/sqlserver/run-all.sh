#!/usr/bin/env bash
# Runs every lesson in order.
set -e
cd "$(dirname "$0")"
# Set the password: export SQLCMDPASSWORD=...
for f in [0-9][0-9]-*/lesson.sql; do
  echo "=== $f"
  sqlcmd -S "${SQL_SERVER:-localhost}" -U "${SQL_USER:-sa}" -P "$SQLCMDPASSWORD" -C -b -f 65001 -i "$f"
done
