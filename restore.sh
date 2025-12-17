#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$BASE_DIR/config.sh"

if [[ $# -ne 1 ]]; then
  echo "Usage: ./restore.sh <encrypted_file.age>"
  exit 1
fi

ENCRYPTED_FILE="$1"
PRIVATE_KEY="$LOCAL_PATH/secure-backup/keys/backup.key"

age -d -i "$PRIVATE_KEY" "$ENCRYPTED_FILE" > restore.tar.zst
zstd -d restore.tar.zst
tar -xf restore.tar
rm restore.tar

echo "✅ Restore completed"
