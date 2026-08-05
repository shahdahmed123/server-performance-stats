#!/bin/bash

echo "======================================="
echo "      SERVER PERFORMANCE STATS"
echo "======================================="
echo

# System Information
echo "Hostname : $(hostname)"
echo "Kernel   : $(uname -r)"
echo "Uptime   : $(uptime -p)"
echo

echo "======================================="
echo "CPU USAGE"
echo "======================================="

cpu_usage=$(top -bn1 | awk '/Cpu/ {print 100 - $8}')
echo "CPU Usage : ${cpu_usage}%"
echo

echo "======================================="
echo "MEMORY USAGE"
echo "======================================="

total_mem=$(free -m | awk '/Mem:/ {print $2}')
used_mem=$(free -m | awk '/Mem:/ {print $3}')
free_mem=$(free -m | awk '/Mem:/ {print $4}')
mem_percent=$(free -m | awk '/Mem:/ {printf "%.2f", ($3/$2)*100}')

echo "Total Memory : ${total_mem} MB"
echo "Used Memory  : ${used_mem} MB"
echo "Free Memory  : ${free_mem} MB"
echo "Usage        : ${mem_percent}%"
echo

echo "======================================="
echo "DISK USAGE"
echo "======================================="

disk_total=$(df -h / | awk 'NR==2 {print $2}')
disk_used=$(df -h / | awk 'NR==2 {print $3}')
disk_free=$(df -h / | awk 'NR==2 {print $4}')
disk_percent=$(df -h / | awk 'NR==2 {print $5}')

echo "Total Disk : $disk_total"
echo "Used Disk  : $disk_used"
echo "Free Disk  : $disk_free"
echo "Usage      : $disk_percent"
echo

echo "======================================="
echo "TOP 5 PROCESSES BY CPU USAGE"
echo "======================================="

ps -eo pid,comm,%cpu --sort=-%cpu | head -6
echo

echo "======================================="
echo "TOP 5 PROCESSES BY MEMORY USAGE"
echo "======================================="

ps -eo pid,comm,%mem --sort=-%mem | head -6
echo

echo "======================================="
echo "      END OF REPORT"
echo "======================================="
