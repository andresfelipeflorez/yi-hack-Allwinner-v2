#!/usr/bin/env bash
# Run on your Mac BEFORE "Reopen in Container" to confirm devcontainer files are correct.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DF="$ROOT/.devcontainer/Dockerfile"
DCJ="$ROOT/.devcontainer/devcontainer.json"

fail() { echo "FAIL: $*" >&2; exit 1; }
ok()   { echo "OK:   $*"; }

[[ -f "$DF" ]] || fail "Missing $DF"
[[ -f "$DCJ" ]] || fail "Missing $DCJ"

if grep -q 'zlibc' "$DF"; then
  fail "Dockerfile contains invalid package 'zlibc' — remove it (use zlib1g-dev only)"
fi

if grep -q 'VARIANT' "$DF" || grep -q 'debian-10' "$DF"; then
  fail "Dockerfile still uses old VARIANT/debian-10 base — replace with bookworm Dockerfile from repo"
fi

if ! grep -q 'devcontainers/base:bookworm' "$DF"; then
  fail "Dockerfile must use: mcr.microsoft.com/devcontainers/base:bookworm"
fi

if grep -q 'docker-compose.yml' "$DCJ"; then
  ok "devcontainer.json uses docker-compose (recommended)"
else
  echo "WARN: devcontainer.json does not reference docker-compose.yml"
fi

ok "Devcontainer files look correct. Rebuild with: Dev Containers: Rebuild Container Without Cache"
