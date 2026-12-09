#!/usr/bin/env bash
set -euo pipefail
src="${1:-data}"; dest="${2:-backups}"; mkdir -p "$dest"; archive="$dest/trading-data-$(date +%Y%m%d-%H%M%S).tar.gz"; tar -czf "$archive" "$src"; printf '%s\n' "$archive"
