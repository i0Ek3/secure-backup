# secure-backup

Back up your data securely and professionally

## Quick Start

### Install Dependencies

```bash
brew install age rclone gnu-tar zstd
```

### Generate Your Own Encryption Key

> DO NOT UPLOAD YOUR `backup.key` file.

```bash
git clone git@github.com:i0Ek3/secure-backup.git
cd secure-backup

mkdir keys ; cd keys

age-keygen -o backup.key

# Export Public Key
grep "public key" backup.key | awk '{print $4}' > backup.pub
```

### Configure rclone → Nextcloud

> If you have set up a local synchronization directory for Nextcloud, you do not need to perform this step. Just configure the $SYNC_PATH in the next step.

```bash
rclone config

> n → new remote
> name：nextcloud
> storage：webdav
> URL：https://your.nextcloud.domain/remote.php/webdav/
> vendor：nextcloud
> user / password: your Nextcloud user/password # If you enabled OTP, then you need setup a new app password

# Test
rclone ls nextcloud:
```

## Backup & Restore

### Configure Path Variables

- `config.sh`
    - `LOCAL_PATH`: path where encrypted files and logs are stored (default: ~).
    - `BACKUP_TARGETS`: the files/directories you want to back up.
    - `SYNC_PATH`: local Nextcloud sync folder where generated encrypted archives will be moved. Set this to the folder used by your Nextcloud desktop client so files are uploaded automatically.
- `backup.sh`
    - The script will create a compressed and age-encrypted archive named like `vault_YYYY-MM-DD_HH-MM-SS.tar.zst.age` in `LOCAL_BACKUP_DIR`, then move that file into `SYNC_PATH` (it will create the directory if missing).

### Run

```bash
# backup
./backup.sh

# restore
./restore.sh your_age_file_path
```

## License

MIT