#!/usr/bin/env bash
# Read-only homelab health check.
set -eu

printf '\n=== UPTIME ===\n'
uptime

printf '\n=== MEMORY ===\n'
free -h

printf '\n=== SWAP ===\n'
swapon --show

printf '\n=== STORAGE ===\n'
df -h -x tmpfs -x devtmpfs

printf '\n=== FAILED SERVICES ===\n'
systemctl --failed --no-pager

printf '\n=== CONTAINERS ===\n'
if command -v docker >/dev/null 2>&1; then
    docker ps --format 'table {{.Names}}\t{{.Status}}'
    docker stats --no-stream
fi
