#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if ! command -v node >/dev/null 2>&1; then
  echo "Install Node.js 22 LTS: https://nodejs.org/" >&2
  exit 1
fi
if [ ! -f .env.local ]; then
  cp .env.example .env.local
  echo "Created .env.local. Configure Supabase before using real data."
fi
if [ ! -d node_modules ]; then npm install; fi
npm run dev
