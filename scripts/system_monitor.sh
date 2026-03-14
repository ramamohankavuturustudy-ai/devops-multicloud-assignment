#!/bin/bash

DATE=$(date +"%Y-%m-%d %H:%M:%S")

echo "===== System Report $DATE =====" >> /var/log/system_monitor.log

echo "CPU & Memory Usage:" >> /var/log/system_monitor.log
top -b -n1 | head -10 >> /var/log/system_monitor.log

echo "Disk Usage:" >> /var/log/system_monitor.log
df -h >> /var/log/system_monitor.log

echo "Top Processes:" >> /var/log/system_monitor.log
ps aux --sort=-%cpu | head -5 >> /var/log/system_monitor.log

echo "===============================" >> /var/log/system_monitor.log
