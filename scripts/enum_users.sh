#!/bin/bash
set -euo pipefail
readonly output_file="all-unames.txt"

usage() {
 cat <<'EOF'
Usage:
  enum_users.sh [-h|--help]

Author:
  ron1n01

Description:
  Enumerates local usernames by parsing /etc/passwd
  and writes results to a text file.
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

cut -d ':' -f1 /etc/passwd > "$output_file"
echo "All usernames have been extracted to file: $output_file" 
