#!/usr/bin/env bash
set -euo pipefail

DB_HOST="${DB_HOST:-127.0.0.1}"
DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-root}"
DB_PASS="${DB_PASS:-}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

MYSQL_CMD=(mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER")
if [[ -n "$DB_PASS" ]]; then
  MYSQL_CMD+=(-p"$DB_PASS")
fi

for f in \
  01_schema.sql \
  02_functions_procedures.sql \
  03_triggers.sql \
  04_views.sql \
  05_seed.sql; do
  echo "Calistiriliyor: $f"
  "${MYSQL_CMD[@]}" < "$SCRIPT_DIR/$f"
done

echo "otel_db basariyla sifirdan kuruldu."
