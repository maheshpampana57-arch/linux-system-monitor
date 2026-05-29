#!/bin/bash

clear

echo "========================================="
echo "        LINUX SYSTEM MONITOR"
echo "========================================="

echo ""
echo "Hostname: $(hostname)"

echo ""
echo "Current Date & Time:"
date

echo ""
echo "System Uptime:"
uptime -p

echo ""
echo "CPU Load:"
top -bn1 | grep "Cpu(s)"

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "Logged In Users:"
who

echo ""
echo "Running Processes:"
ps aux | wc -l

echo ""
echo "Internet Connectivity:"
ping -c 1 google.com > /dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "Internet Status: Connected"
else
    echo "Internet Status: Not Connected"
fi

echo ""
echo "========================================="
echo "      SYSTEM MONITOR COMPLETED"
echo "========================================="
