#!/bin/bash

echo "TOP 5 folders of maximum size arranged in descending order (path and size):"

du -h --max-depth=1 "$1" 2>/dev/null | sort -hr | tail -n +2 | head -n 5 | \
awk '{printf "%d - %s/, %s\n", NR, $2, $1}'