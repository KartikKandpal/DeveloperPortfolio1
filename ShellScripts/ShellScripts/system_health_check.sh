#!/usr/bin/env bash
{ echo "=== SYSTEM HEALTH (Q2 - CO2) | Kartik Kandpal ==="; date; uptime -p; free -h; df -h /; } | tee health_report.log
