#!/usr/bin/env bash
# Build a ready-to-query SQLite database from the schema + CSVs.
# Usage:  bash scripts/build_sqlite.sh
set -euo pipefail

OUT="canteen.sqlite"
rm -f "$OUT"

echo "→ Creating schema..."
sqlite3 "$OUT" < sql/schema_sqlite.sql

echo "→ Loading CSVs..."
for csv in csv/*.csv; do
  table=$(basename "$csv" .csv)
  echo "   • $table"
  sqlite3 "$OUT" <<SQL
.mode csv
.import --skip 1 '$csv' $table
SQL
done

echo "✓ Done. Try:  sqlite3 $OUT 'SELECT COUNT(*) FROM Dish;'"
