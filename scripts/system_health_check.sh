#!/usr/bin/env bash

set -euo pipefail

HOSTNAME=$(hostname)
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

CPU_LOAD=$(uptime | awk -F'load average:' '{ print $2 }' | xargs)
MEM_USED_PERCENT=$(free | awk '/Mem:/ { printf "%.2f", $3/$2 * 100 }')
DISK_USED_PERCENT=$(df / | awk 'NR==2 { print $5 }')

cat <<EOF
timestamp="${TIMESTAMP}"
host="${HOSTNAME}"
cpu_load="${CPU_LOAD}"
memory_used_percent=${MEM_USED_PERCENT}
disk_used_percent="${DISK_USED_PERCENT}"
EOF
