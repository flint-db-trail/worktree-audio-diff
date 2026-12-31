#!/usr/bin/env sh
set -eu
db="${1:?sqlite db path required}"
a=$(mktemp); b=$(mktemp)
trap 'rm -f "$a" "$b"' EXIT
sqlite3 "$db" "SELECT path FROM tracks ORDER BY path;" > "$a"
git worktree list --porcelain | awk '/^worktree /{print $2}' | sort > "$b"
diff -u "$a" "$b" || true