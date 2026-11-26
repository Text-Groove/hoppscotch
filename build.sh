#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# The frontend build reads VITE_* vars from the root .env; without it the sitemap step crashes
if [ ! -f .env ]; then
  echo "No .env found, copying .env.example to .env" >&2
  cp .env.example .env
fi

docker build -f prod.Dockerfile --target aio -t registry-primary.textgroove.cloud/hoppscotch .
