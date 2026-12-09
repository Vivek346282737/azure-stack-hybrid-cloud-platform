#!/usr/bin/env bash
set -euo pipefail
warn=0
check(){ local name="$1"; shift; if "$@" >/dev/null 2>&1; then printf 'PASS %s\n' "$name"; else printf 'WARN %s\n' "$name"; warn=1; fi; }
check "disk space" bash -c 'test "$(df --output=pcent / | tail -1 | tr -dc 0-9)" -lt 90'
check "memory available" bash -c 'test "$(awk "/MemAvailable/{print \$2}" /proc/meminfo)" -gt 102400'
check "ssh configuration" test -f /etc/ssh/sshd_config
check "log directory" test -d /var/log
exit "$warn"
