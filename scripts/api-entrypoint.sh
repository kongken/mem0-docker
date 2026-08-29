#!/bin/sh
set -eu

secret_file="${MEM0_JWT_SECRET_FILE:-/app/secrets/jwt-secret}"

if [ -z "${JWT_SECRET:-}" ]; then
  if [ ! -s "$secret_file" ]; then
    mkdir -p "$(dirname "$secret_file")"
    umask 077
    python -c 'import secrets; print(secrets.token_urlsafe(64))' > "${secret_file}.tmp"
    mv "${secret_file}.tmp" "$secret_file"
  fi

  JWT_SECRET=$(cat "$secret_file")
  export JWT_SECRET
fi

alembic -c /app/alembic.ini upgrade head
exec "$@"
