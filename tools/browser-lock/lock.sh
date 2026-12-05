#!/usr/bin/env bash
# browser-lock: one bot per platform at a time.
#
# Usage: lock.sh check|take|release <platform> <agent> [task]
#
# Env:
#   LOCK_DIR  where lock files live (default: $HOME/.browser-locks)
#   LOCK_TTL  seconds before a lock counts as stale (default: 2700, 45 min)
#
# Exit codes: 0 ok, 1 busy, 2 usage error.

set -u

LOCK_DIR="${LOCK_DIR:-$HOME/.browser-locks}"
LOCK_TTL="${LOCK_TTL:-2700}"

cmd="${1:-}"
platform="$(printf '%s' "${2:-}" | tr 'A-Z' 'a-z')"
agent="${3:-}"
task="${4:-}"

if [ -z "$cmd" ] || [ -z "$platform" ] || [ -z "$agent" ]; then
  echo "usage: lock.sh check|take|release <platform> <agent> [task]"
  exit 2
fi

mkdir -p "$LOCK_DIR"
file="$LOCK_DIR/$platform.lock"
now="$(date +%s)"

mtime() { stat -c %Y "$1" 2>/dev/null || stat -f %m "$1"; }

# A lock is "held" if the file exists and is younger than the TTL.
held() {
  [ -f "$file" ] && [ $(( now - $(mtime "$file") )) -lt "$LOCK_TTL" ]
}

# True if the current lock belongs to this agent.
mine() {
  grep -q "^${agent}|" "$file" 2>/dev/null
}

case "$cmd" in
  check)
    if held; then
      echo "BUSY: $(cat "$file")"
      exit 1
    fi
    echo "FREE"
    ;;
  take)
    if held && ! mine; then
      echo "BUSY: $(cat "$file")"
      exit 1
    fi
    echo "${agent}|$(date '+%F %H:%M %Z')|${task}" > "$file"
    echo "TAKEN by $agent"
    ;;
  release)
    if [ -f "$file" ] && mine; then
      rm -f "$file"
      echo "RELEASED"
    else
      echo "not held by $agent"
    fi
    ;;
  *)
    echo "usage: lock.sh check|take|release <platform> <agent> [task]"
    exit 2
    ;;
esac
