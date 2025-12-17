#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$BASE_DIR/config.sh"

mkdir -p "$LOCAL_BACKUP_DIR" "$(dirname "$LOG_FILE")"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="${BACKUP_PREFIX}_${DATE}.tar"
OUTPUT_FILE="$LOCAL_BACKUP_DIR/${BACKUP_PREFIX}_${DATE}.tar.zst.age"
ENCRYPTED_NAME="$(basename "$OUTPUT_FILE")"

echo "[$(date)] 🔐 Backup started" >> "$LOG_FILE"

gtar -cf - "${EXCLUDES[@]}" "${BACKUP_TARGETS[@]}" \
| zstd -T0 -3 \
| age -R "$AGE_PUBLIC_KEY" \
> "$OUTPUT_FILE"

echo "[$(date)] 📦 Encrypted archive created: $ENCRYPTED_NAME" >> "$LOG_FILE"

# Use SYNC_PATH from config.sh if set; else fallback to default
SYNC_PATH=${SYNC_PATH:-"$LOCAL_PATH/Nextcloud"}
mkdir -p "$SYNC_PATH"

# Move the encrypted file into the sync directory (do not rename)
mv "$OUTPUT_FILE" "$SYNC_PATH/"

echo "[$(date)] Moved $ENCRYPTED_NAME to $SYNC_PATH" >> "$LOG_FILE"

# If you want to use rclone to upload directly to Nextcloud, remove the following 5 lines comment
#rclone copy \
#  "$LOCAL_BACKUP_DIR/$ENCRYPTED_NAME" \
#  "$RCLONE_REMOTE:$RCLONE_REMOTE_DIR" \
#  --progress

#echo "[$(date)] ☁️ Uploaded to Nextcloud" >> "$LOG_FILE"

# Only the latest 3 copies are saved locally
ls -1t "$LOCAL_BACKUP_DIR"/*.age 2>/dev/null | tail -n +4 | xargs -r rm --

echo "[$(date)] ✅ Backup finished" >> "$LOG_FILE"