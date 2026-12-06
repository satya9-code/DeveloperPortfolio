#!/bin/bash
# Q1 (CO1): Collects system profile + common Linux command outputs into text files.
# Usage: bash system_profile.sh
OUT="$(dirname "$0")/outputs"
mkdir -p "$OUT"

{
  echo "=== SYSTEM PROFILE ==="
  echo "Generated on: $(date)"
  echo "User        : $(whoami)"
  echo "Hostname    : $(hostname)"
  echo "Kernel/OS   : $(uname -a)"
  echo "Uptime      : $(uptime -p 2>/dev/null)"
  echo
  echo "--- OS release ---";  cat /etc/os-release 2>/dev/null
  echo "--- CPU ---";         lscpu 2>/dev/null | head -n 15
  echo "--- Memory ---";      free -h
  echo "--- Disk ---";        df -h
} > "$OUT/system_profile.txt"

{ echo "## pwd";  pwd; echo; echo "## ls -la"; ls -la; } > "$OUT/navigation.txt"
{ echo "## whoami"; whoami; echo "## id"; id; echo "## groups"; groups; } > "$OUT/users.txt"
{ echo "## ps aux (top 15)"; ps aux | head -n 15; echo; echo "## top (1 snapshot)"; top -b -n 1 | head -n 15; } > "$OUT/processes.txt"
{ echo "## ip addr"; ip addr 2>/dev/null || ifconfig; echo "## ping google.com (3)"; ping -c 3 google.com; } > "$OUT/network.txt"
{ echo "## echo & redirection demo"; echo "hello linux" > /tmp/demo.txt; cat /tmp/demo.txt; echo "## grep demo"; grep -i "linux" /tmp/demo.txt; echo "## wc"; wc /tmp/demo.txt; } > "$OUT/file_commands.txt"

echo "Done. Outputs saved in: $OUT"
