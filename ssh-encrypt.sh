#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 4 || ( $1 != encrypt && $1 != decrypt ) ]]; then
    echo "Usage: $0 encrypt|decrypt KEY INPUT OUTPUT" >&2
    exit 2
fi

if ! command -v age >/dev/null 2>&1; then
    echo "Error: age is required and must be available on PATH." >&2
    exit 1
fi

if [[ $1 == encrypt ]]; then
    exec age --encrypt --armor --recipients-file "$2" --output "$4" -- "$3"
else
    exec age --decrypt --identity "$2" --output "$4" -- "$3"
fi
