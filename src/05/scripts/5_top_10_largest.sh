#!/bin/bash

echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"

find "$1" -type f -exec du -h {} + 2>/dev/null | sort -hr | head -n 10 | \
awk '{
    split($2, parts, ".");
    type = (length(parts) > 1) ? parts[length(parts)] : "no type";    
    printf "%d - %s/, %s, %s\n", NR, $2, $1, type;
}'
