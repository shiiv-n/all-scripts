#!/bin/bash

# Backup output directory
BACKUP_DIR="/all-db-backup/databases/$(date +%F_%H-%M)"
mkdir -p "$BACKUP_DIR"

# Get list of all databases
databases=$(mysql -e "SHOW DATABASES;" | grep -Ev "(Database|information_schema|performance_schema|mysql|sys)")

# Loop through each database and back up in background
for db in $databases; do
    {
        echo "Starting backup for: $db"
        mysqldump --single-transaction --quick --lock-tables=false "$db" > "$BACKUP_DIR/${db}.sql"
        echo "Finished backup for: $db"
    } &
done

# Wait for all background tasks to finish
wait

echo "All database backups completed. Files saved in: $BACKUP_DIR"
