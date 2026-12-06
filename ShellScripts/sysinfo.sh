#!/bin/bash
# Author: Megha Dafouti | Capstone Question 2A - System Information Report

NAME="Megha Dafouti"
ROLL_NO="2601010102"
CPU_MODEL=$(sysctl -n machdep.cpu.brand_string 2>/dev/null || system_profiler SPHardwareDataType | awk -F': ' '/Chip/{print $2}')
CPU_CORES=$(sysctl -n hw.ncpu)
MEM_GB=$(( $(sysctl -n hw.memsize) / 1073741824 ))
MEM_FREE_MB=$(vm_stat | awk '/Pages free/ {gsub(/\./,"",$3); print int($3 * 4096 / 1048576)}')

echo "=========================================="
echo "Name: $NAME | Roll No: $ROLL_NO"
echo "Date: $(date)"
echo "=========================================="
echo "CPU Model: $CPU_MODEL"
echo "CPU Cores: $CPU_CORES"
echo "Total Memory: ${MEM_GB} GB | Free Pages Memory: ~${MEM_FREE_MB} MB"
echo ""
echo "Top 3 Processes by CPU Usage:"
ps aux | sort -rk 3 | head -n 4
echo "=========================================="
echo "Report generated successfully."
