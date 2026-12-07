#!/usr/bin/env bash
# ==============================================================================
# Script Name : system_health_check.sh
# Description : Audits system uptime, memory, and root disk usage thresholds.
# Author      : Kartik Kandpal
# Course      : Beginner Developer Ecosystem (Q2 - CO2)
# ==============================================================================

set -euo pipefail

THRESHOLD=80
REPORT_FILE="health_report_$(date +%Y%m%d_%H%M%S).log"

{
  echo "================================================="
  echo "SYSTEM HEALTH CHECK REPORT (Q2 - CO2)"
  echo "Author   : Kartik Kandpal"
  echo "Date     : $(date)"
  echo "Hostname : $(hostname)"
  echo "Uptime   : $(uptime -p)"
  echo "================================================="

  echo -e "\n--- Memory Usage ---"
  free -h

  echo -e "\n--- Disk Usage Check ---"
  DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
  echo "Root Partition Usage: ${DISK_USAGE}%"

  if [ "$DISK_USAGE" -ge "$THRESHOLD" ]; then
    echo "[WARNING] Disk usage is above ${THRESHOLD}%!"
  else
    echo "[OK] Disk usage is within normal limits."
  fi
} | tee "$REPORT_FILE"

echo ""
echo "[SUCCESS] Health report saved to ShellScripts/$REPORT_FILE"
