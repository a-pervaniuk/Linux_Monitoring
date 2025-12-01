#!/bin/bash

ip_addr=$(./scripts/8_ip.sh | awk '{print $3}') # или $4
mask=$(ipcalc $ip_addr | grep Netmask: | awk '{print $2}')
echo "MASK = $mask"