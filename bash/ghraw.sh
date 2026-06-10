#!/usr/bin/env bash
set -euo pipefail

usage() {
	  cat <<'EOF'
Usage:
  ghraw.sh [-h|--help]

Author:
  ron1n01

Description:
  Converts a standard GitHub file URL into a raw.githubusercontent.com
  URL and downloads the file while preserving the original filename.
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
	  usage
	    exit 0
fi

read -r -p "Enter GitHub URL: " url

if [[ ! "$url" =~ ^https://github.com/ ]]; then
	  echo "Error: Not a valid GitHub URL"
	    exit 1
fi

path="${url#https://github.com/}"

IFS='/' read -r user repo blob branch rest <<< "$path"

if [[ "$blob" != "blob" ]]; then
  echo "Error: URL does not reference a file (missing /blob/)"
  exit 1
fi

raw_url="https://raw.githubusercontent.com/$user/$repo/$branch/$rest"

echo "Downloading:"
echo "$raw_url"

curl -O "$raw_url"

