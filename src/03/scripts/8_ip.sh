#!/bin/bash

ip_var=$(ip a | grep 'inet ' | awk '{print $2}' | tr '\n' '\t' | sed 's/\t$//')
echo "IP = $ip_var"