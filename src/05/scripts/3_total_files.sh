#!/bin/bash

TOTAL_FILES=$(find "$1" -type f 2>/dev/null | wc -l)
echo "Total number of files = $TOTAL_FILES"