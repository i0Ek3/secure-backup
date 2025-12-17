#!/usr/bin/env bash

LOCAL_PATH="~"

# Define backup targets (files/directories to back up)
BACKUP_TARGETS=(
)

LOCAL_BACKUP_DIR="$LOCAL_PATH/secure-backup/output"

AGE_PUBLIC_KEY="$LOCAL_PATH/secure-backup/keys/backup.pub"

BACKUP_PREFIX="vault"

LOG_FILE="$LOCAL_PATH/secure-backup/logs/backup.log"

# Local sync path for your Nextcloud desktop client (change to your sync folder)
SYNC_PATH="$LOCAL_PATH/Nextcloud"

# Nextcloud（rclone remote name）
RCLONE_REMOTE="nextcloud"
RCLONE_REMOTE_DIR="encrypted-backups"