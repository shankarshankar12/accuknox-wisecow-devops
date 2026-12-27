#!/bin/bash
# Application Health Checker Script
# Usage: ./app-health-check.sh <URL>
URL=${1:-http://localhost:4499}

STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

if [ "$STATUS" -ge 200 ] && [ "$STATUS" -lt 400 ]; then
  echo "Application is UP. URL: $URL, HTTP Status: $STATUS"
else
  echo "Application is DOWN. URL: $URL, HTTP Status: $STATUS"
fi
