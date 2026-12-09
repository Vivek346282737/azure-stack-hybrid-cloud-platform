#!/usr/bin/env bash
set -euo pipefail
archive="${1:?archive path required}"; dest="${2:-restore-test}"; test -f "$archive"; mkdir -p "$dest"; tar -xzf "$archive" -C "$dest"; test "$(find "$dest" -type f | wc -l)" -gt 0; printf '%s\n' "$dest"
