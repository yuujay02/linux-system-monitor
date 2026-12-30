
#!/bin/bash

# Linux System Monitoring Tool

echo "======================================"
echo "       LINUX SYSTEM MONITOR"
echo "======================================"

echo ""
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo ""

echo "----------- CPU INFORMATION ----------"

CPU_USAGE=$(top -bn1 | awk -F'[, ]+' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i=="id") {print 100-$(i-1); exit}}')

echo "CPU Usage: ${CPU_USAGE}%"

echo ""
echo "----------- MEMORY INFORMATION -------"

free -h

echo ""
echo "----------- DISK INFORMATION ---------"

df -h /

echo ""
echo "----------- RUNNING PROCESSES -------"

ps -e --no-headers | wc -l

echo ""
echo "----------- SYSTEM STATUS -----------"

echo "System monitoring completed!"

echo "======================================"

