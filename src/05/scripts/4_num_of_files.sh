#!/bin/bash

DIR="$1"

CONF_FILES=$(find "$DIR" -type f -name "*.conf" 2>/dev/null | wc -l)
TEXT_FILES=$(find "$DIR" -type f -name "*.txt" 2>/dev/null | wc -l)
EXEC_FILES=$(find "$DIR" -type f -executable 2>/dev/null | wc -l)
LOG_FILES=$(find "$DIR" -type f -name "*.log" 2>/dev/null | wc -l)
ARCHIVE_FILES=$(find "$DIR" -type f \
\( -name '*.zip' -o -name '*.rar' -o -name '*.tar' -o -name '*.7z' -o -name '*.bz2' -o -name '*.gz' \) \
2>/dev/null | wc -l)
SYM_LINKS=$(find "$DIR" -type l 2>/dev/null | wc -l)


echo "Number of:"
echo "Configuration files (with the .conf extension) = $CONF_FILES"
echo "Text files = $TEXT_FILES"
echo "Executable files = $EXEC_FILES"
echo "Log files (with the extension .log) = $LOG_FILES"
echo "Archive files = $ARCHIVE_FILES"
echo "Symbolic links = $SYM_LINKS"