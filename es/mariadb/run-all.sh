#!/usr/bin/env bash
# Ejecuta todas las lecciones en orden. Pedirá la contraseña en cada lección; para evitarlo usa un archivo ~/.my.cnf.
set -e
cd "$(dirname "$0")"
for f in [0-9][0-9]-*/lesson.sql; do
  echo "=== $f"
  mariadb -u "${MARIADB_USER:-root}" < "$f"
done
