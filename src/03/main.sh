#!/bin/bash

if [ "$#" -ne 4 ]; then
    echo "Wrong number of parameters! Enter 4 parameters from 1 to 6"
    exit 1
fi

for num in "$@"; do
    if ! [[ "$num" =~ ^[1-6]$ ]]; then
        echo "Parameter $num is not a number from 1 to 6! Enter 4 parameters from 1 to 6"
        exit 1
    fi
done

if [ "$1" -eq "$2" ] && [ "$3" -eq "$4" ]; then
    echo "The font and background colors of the value names must not match. Change 1st or 2nd parameter."
    echo "The font and background colors of the values must not match. Change 3rd or 4th parameter."
    exit 1
elif [ "$1" -eq "$2" ]; then
    echo "The font and background colors of the value names must not match. Change 1st or 2nd parameter."
    exit 1
elif [ "$3" -eq "$4" ]; then
    echo "The font and background colors of the values must not match. Change 3rd or 4th parameter."
    exit 1
fi

declare -A font_colors=(
    [1]=97 # white
    [2]=31 # red
    [3]=32 # green
    [4]=34 # blue
    [5]=35 # purple
    [6]=30 # black
)

declare -A back_colors=(
    [1]=107 # white
    [2]=41 # red
    [3]=42 # green
    [4]=44 # blue
    [5]=45 # purple
    [6]=40 # black
)

name_back=${back_colors[$1]}
name_font=${font_colors[$2]}
val_back=${back_colors[$3]}
val_font=${font_colors[$4]}

print_with_color() {
    awk -F' = ' \
    -v name_back="$name_back" \
    -v name_font="$name_font" \
    -v val_back="$val_back" \
    -v val_font="$val_font" \
    '{printf "\033[" name_back ";" name_font "m%s\033[0m = \033[" val_back ";" val_font "m%s\033[0m\n", $1, $2}'
}

chmod +x ./scripts/*.sh

print_sys_info() {
    ./scripts/1_hostname.sh | print_with_color
    ./scripts/2_timezone.sh | print_with_color
    ./scripts/3_user.sh | print_with_color
    ./scripts/4_os.sh | print_with_color
    ./scripts/5_date.sh | print_with_color
    ./scripts/6_uptime.sh | print_with_color
    ./scripts/7_uptime_sec.sh | print_with_color
    ./scripts/8_ip.sh | print_with_color
    ./scripts/9_mask.sh | print_with_color
    ./scripts/10_gateway.sh | print_with_color
    ./scripts/11_ram_total.sh | print_with_color
    ./scripts/12_ram_used.sh | print_with_color
    ./scripts/13_ram_free.sh | print_with_color
    ./scripts/14_space_root.sh | print_with_color
    ./scripts/15_space_root_used.sh | print_with_color
    ./scripts/16_space_root_free.sh | print_with_color
}

print_sys_info