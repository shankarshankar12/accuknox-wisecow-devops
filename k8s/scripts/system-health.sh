#!/bin/bash
# System Health Monitoring Script
THRESHOLD=80
LOG_FILE="system-health.log"

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
MEM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
PROCESSES=$(ps aux --no-headers | wc -l)

echo "CPU Usage: $CPU%"
echo "Memory Usage: $MEM%"
echo "Disk Usage: $DISK%"
echo "Running Processes: $PROCESSES"

check() {
  if [ "$(echo "$1 > $THRESHOLD" | bc -l)" -eq 1 ]; then
    echo "ALERT: $2 usage is $1% (above $THRESHOLD%)" | tee -a "$LOG_FILE"
  fi
}

check "$CPU" "CPU"
check "$MEM" "Memory"
check "$DISK" "Disk"
echo "Health check completed."
