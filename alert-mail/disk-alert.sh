#!/bin/bash

THRESHOLD=1
EMAIL="shvnrsh99@gmail.com"
HOSTNAME=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')

USAGE=$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')
DISK=$(df -P / | awk 'NR==2 {print $1}')

if [ "$USAGE" -ge "$THRESHOLD" ]; then
    SUBJECT="WARNING: Disk Usage ${USAGE}% on ${HOSTNAME}"

    BODY="Disk Space Alert

Server: ${HOSTNAME}
Filesystem: ${DISK}
Mount Point: /
Disk Usage: ${USAGE}%
Threshold: ${THRESHOLD}%
Time: ${DATE}

Please check the server disk space."

    echo "$BODY" | mail -s "$SUBJECT" "$EMAIL"
fi
