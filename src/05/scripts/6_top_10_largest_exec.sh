#!/bin/bash

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file): "

find "$1" -type f -executable -exec du -h {} + 2>/dev/null | sort -hr | head -n 10 | \
while read -r size path; do
    if [ -f "$path" ] && [ -r "$path" ]; then
        hash=$(md5sum "$path" | awk '{print $1}')
        printf "%d - %s, %s, %s\n" "$((++count))" "$path" "$size" "$hash"
    fi
done