#!/bin/bash

upt=$(uptime -p | sed 's/up //')
echo "UPTIME = $upt"