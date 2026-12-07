#!/usr/bin/env bash
set -euo pipefail

{
  echo "================================================================="
  echo "QUESTION 1 (CO1): SYSTEM PROFILE & LINUX COMMAND OUTPUTS"
  echo "Student Name : Kartik Kandpal"
  echo "Program      : B.Tech. CSE (Robotics & AI) — K.R. Mangalam University"
  echo "Date & Time  : $(date)"
  echo "================================================================="

  echo -e "\n[1] KERNEL & OS VERSION ($ uname -a && lsb_release -a)"
  echo "-----------------------------------------------------------------"
  uname -a
  lsb_release -a 2>/dev/null || cat /etc/os-release

  echo -e "\n[2] HOST & UPTIME ($ hostname && uptime)"
  echo "-----------------------------------------------------------------"
  hostname
  uptime

  echo -e "\n[3] CPU & MEMORY USAGE ($ lscpu && free -h)"
  echo "-----------------------------------------------------------------"
  lscpu | grep -E "Model name|Architecture|CPU\(s\):"
  free -h

  echo -e "\n[4] DISK SPACE UTILIZATION ($ df -h /)"
  echo "-----------------------------------------------------------------"
  df -h /

  echo -e "\n[5] DIRECTORY STRUCTURE & PERMISSIONS ($ ls -la ..)"
  echo "-----------------------------------------------------------------"
  ls -la ..

  echo -e "\n[6] TOP RUNNING PROCESSES ($ ps aux --sort=-%mem | head -n 6)"
  echo "-----------------------------------------------------------------"
  ps aux --sort=-%mem | head -n 6

  echo -e "\n[7] NETWORK INTERFACES ($ ip -brief addr)"
  echo "-----------------------------------------------------------------"
  ip -brief addr
} > system_profile.txt

cat system_profile.txt
