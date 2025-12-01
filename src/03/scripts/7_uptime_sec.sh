#!/bin/bash

upt_sec=$(cat /proc/uptime | awk '{print $1}')
echo "UPTIME_SEC = $upt_sec seconds"