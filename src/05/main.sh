#!/bin/bash

start_time=$(date +%s.%N)

DIR="$1"

if [ $# -ne 1 ]; then
    echo "Wrong number of parameters! Enter 1 parameter"
    exit 1
fi

if [[ "$DIR" != */ ]]; then
    echo "Wrong parameter! The parameter must end with '/'"
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "Error: there is no such directory"
    exit 1
fi

chmod +x ./scripts/*.sh

./scripts/1_total_folders.sh "$DIR"
./scripts/2_top_5_folders.sh "$DIR"
./scripts/3_total_files.sh "$DIR"
./scripts/4_num_of_files.sh "$DIR"
./scripts/5_top_10_largest.sh "$DIR"
./scripts/6_top_10_largest_exec.sh "$DIR"

end_time=$(date +%s.%N)

exec_time=$(echo "$end_time - $start_time" | bc | awk '{printf "%.1f", $0}')
echo "Script execution time (in seconds) = $exec_time"
