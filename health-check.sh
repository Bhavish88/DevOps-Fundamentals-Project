#!/bin/bash

echo "========================================"
echo "       SERVER HEALTH CHECK REPORT       "
echo "========================================"
echo "Date & Time : $(date)"
echo "Hostname    : $(hostname)"
echo "----------------------------------------"

echo -e "\n[1] CPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print "Used: " $2 + $4 "% | Idle: " $8 "%"}'

echo -e "\n[2] Memory Usage:"
free -h

echo -e "\n[3] Disk Usage:"
df -h /

echo -e "\n[4] Server Uptime:"
uptime -p

echo -e "\n[5] Logged-in Users:"
who

echo -e "\n[6] Top 5 Running Processes (by CPU):"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
echo "========================================"
