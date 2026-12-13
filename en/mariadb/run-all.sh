#!/usr/bin/env bash
# Runs every lesson in order. It asks for the password on each lesson; to avoid that, use a ~/.my.cnf file.
set -e
cd "$(dirname "$0")"
for f in [0-9][0-9]-*/lesson.sql; do
  echo "=== $f"
  mariadb -u "${MARIADB_USER:-root}" < "$f"
done
