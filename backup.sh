#!/usr/bin/env bash
set -euo pipefail

backup_dir="$HOME/backups"
stamp=$(date +%F)
db="emp"
file="$backup_dir/$db-$stamp.sql.gz"

mkdir -p "$backup_dir"
sudo mariadb-dump --single-transaction --databases "$db" | gzip > "$file"
echo "Saved $file"
ls -1t "$backup_dir/$db"-*.sql.gz | tail -n +8 | xargs -r rm --
scp "$file" sysadmin@192.168.122.201:lst2-backups/