#!/usr/bin/env bash
# Author: Rishab Rahi
# Purpose: Display a concise system information report.

set -u

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
NAME="Rishab Rahi"
ROLL_NO="2601060139"

echo "========================================"
echo " SYSTEM INFORMATION REPORT"
echo " Name: ${NAME}"
echo " Roll Number: ${ROLL_NO}"
echo " Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo "========================================"

CPU_MODEL="$(awk -F': ' '/model name/ {print $2; exit}' /proc/cpuinfo 2>/dev/null || true)"
CPU_CORES="$(nproc 2>/dev/null || echo 'Unavailable')"
if [[ -z "$CPU_MODEL" ]]; then CPU_MODEL="Unavailable"; fi

echo
echo "CPU Model : ${CPU_MODEL}"
echo "CPU Cores : ${CPU_CORES}"

echo
echo "Memory:"
free -h

echo
echo "Top 3 processes by CPU usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo
echo "Report generated successfully."
