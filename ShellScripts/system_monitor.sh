#!/bin/bash
# Simple system health check with warning thresholds
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
MEM=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
echo "Disk used  : ${DISK}%"
echo "Memory used: ${MEM}%"
[ "$DISK" -gt 80 ] && echo "WARNING: disk usage high!"
[ "$MEM"  -gt 80 ] && echo "WARNING: memory usage high!"
echo "Logged-in users: $(who | wc -l)"
