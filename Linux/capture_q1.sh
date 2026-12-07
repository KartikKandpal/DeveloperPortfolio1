#!/usr/bin/env bash
set -euo pipefail

{
  echo "================================================================="
  echo "QUESTION 1 (CO1): SYSTEM PROFILE & LINUX COMMAND OUTPUTS"
  echo "Student: Kartik Kandpal | Branch: B.Tech. CSE (Robotics & AI)"
  echo "Timestamp: $(date)"
  echo "================================================================="

  echo -e "\n[1] KERNEL & OS RELEASE (uname -a && lsb_release -a)"
  echo "-----------------------------------------------------------------"
  uname -a
  lsb_release -a 2>/dev/null || cat /etc/os-release

  echo -e "\n[2] HOST & UPTIME (hostname && uptime)"
  echo "-----------------------------------------------------------------"
  hostname
  uptime

  echo -e "\n[3] CPU & MEMORY TELEMETRY (lscpu && free -h)"
  echo "-----------------------------------------------------------------"
  lscpu | grep -E "Model name|Architecture|CPU\(s\):"
  free -h

  echo -e "\n[4] FILESYSTEM DISK USAGE (df -h /)"
  echo "-----------------------------------------------------------------"
  df -h /

  echo -e "\n[5] PORTFOLIO DIRECTORY STRUCTURE & PERMISSIONS (ls -la ..)"
  echo "-----------------------------------------------------------------"
  ls -la ..

  echo -e "\n[6] ACTIVE PROCESSES SNAPSHOT (ps aux --sort=-%mem | head -n 6)"
  echo "-----------------------------------------------------------------"
  ps aux --sort=-%mem | head -n 6

  echo -e "\n[7] NETWORK INTERFACES (ip -brief addr)"
  echo "-----------------------------------------------------------------"
  ip -brief addr
} > system_profile.txt

cat system_profile.txt
