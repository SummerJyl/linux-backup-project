# Linux Backup Project

Bash scripts for backing up and checking a MariaDB server on Debian VMs.

## Scripts
- `backup.sh`: dumps the `emp` database, keeps the newest 7 local backups and copies each new one to a second server.
- `healthcheck.sh`: checks MariaDB, the web server on port 8181 and disk usage (under 80%).

## Usage
```bash
bash backup.sh
bash healthcheck.sh
```

## Requirements
- A database user that can read `emp` (no `sudo` needed)
- An SSH key set up for the second server

## Tested
Restored a backup into a separate database and the row counts matched.