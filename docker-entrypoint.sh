#!/bin/sh
set -e

PRISMA=/app/node_modules/.pnpm/node_modules/.bin/prisma
SCHEMA=/app/apps/api/prisma/schema.prisma

echo "Running database migrations..."
$PRISMA migrate deploy --schema "$SCHEMA"

echo "Starting API..."
exec node /app/apps/api/dist/src/main.js
