#!/usr/bin/env bash
# Ejecuta todas las lecciones en orden.
set -e
cd "$(dirname "$0")"
# Define la contraseña: export SQLCMDPASSWORD=...
for f in [0-9][0-9]-*/lesson.sql; do
  echo "=== $f"
  sqlcmd -S "${SQL_SERVER:-localhost}" -U "${SQL_USER:-sa}" -P "$SQLCMDPASSWORD" -C -b -f 65001 -i "$f"
done
