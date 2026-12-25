#!/usr/bin/env bash
set -eu
cd -- "$(dirname -- "$0")/.."
export PATH=/usr/bin:/bin
output=$(/bin/bash "./generate_azure_migrate_csv.sh" -h) || {
  printf '%s\n' 'Explicit help must exit zero' >&2
  exit 1
}
grep -q '^Usage:' <<< "$output"
