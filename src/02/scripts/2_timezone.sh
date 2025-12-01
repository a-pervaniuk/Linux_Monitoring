#!/bin/bash

raw_result=$(timedatectl | awk -F': ' '/Time zone:/ {print $2}')
zone_code=$(echo "$raw_result" | awk '{print $3}' | awk -F '' '{print $1 $3}')
time_zone=$(echo "$raw_result" | awk -F ' ' '{print $1}')
echo "TIMEZONE = $time_zone UTC $zone_code"