#!/bin/bash

# system_info.sh
# Displays basic system information and logs it to a file

LOGFILE=~/linux_assignment/logs/system_log_$(date +%Y%m%d).log

{
echo "=========================================="
echo "Welcome, AHMAD NAZRUL IZHAM BIN AMRI!"
echo "System Information Report"
echo "=========================================="
echo ""

echo "----- Date and Time -----"
date
echo ""

echo "----- Disk Usage -----"
df -h
echo ""

echo "----- Memory Usage -----"
free -h
echo ""

echo "----- Top 5 Processes by CPU -----"
ps aux --sort=-%cpu | head -6
echo ""

echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
} | tee "$LOGFILE"
