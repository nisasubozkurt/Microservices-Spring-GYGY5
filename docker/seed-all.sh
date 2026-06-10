#!/bin/bash
set -e

echo ">>> Product DB (5435)..."
PGPASSWORD=test12345 psql -h localhost -p 5435 -U postgres -d products -f "$(dirname "$0")/seed-product-db.sql"

echo ""
echo ">>> User DB (5434)..."
PGPASSWORD=test12345 psql -h localhost -p 5434 -U postgres -d users -f "$(dirname "$0")/seed-user-db.sql"

echo ""
echo "Tamamlandi."
