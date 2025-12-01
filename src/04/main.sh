#!/bin/bash

CONFIG_FILE="config.conf"

if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
fi

# default colors
default_1b=1
default_1f=6
default_2b=3
default_2f=4

# installing default values to config vars if they are empty or incorrect
if ! [[ "${column1_background:-}" =~ ^[1-6]$ ]]; then
    column1_background=$default_1b
fi
if ! [[ "${column1_font_color:-}" =~ ^[1-6]$ ]]; then
    column1_font_color=$default_1f
fi
if ! [[ "${column2_background:-}" =~ ^[1-6]$ ]]; then
    column2_background=$default_2b
fi
if ! [[ "${column2_font_color:-}" =~ ^[1-6]$ ]]; then
    column2_font_color=$default_2f
fi

# flags to check if default values are installed
flag_default_1b=0
flag_default_1f=0
flag_default_2b=0
flag_default_2f=0

if [ "$column1_background" -eq "$default_1b" ]; then flag_default_1b=1; fi
if [ "$column1_font_color" -eq "$default_1f" ]; then flag_default_1f=1; fi
if [ "$column2_background" -eq "$default_2b" ]; then flag_default_2b=1; fi
if [ "$column2_font_color" -eq "$default_2f" ]; then flag_default_2f=1; fi

# color conflicts
if [ "$column1_background" -eq "$column1_font_color" ] && [ "$column2_background" -eq "$column2_font_color" ]; then
    echo "The font and background colors of the value names must not match. Change 1st or 2nd parameter."
    echo "The font and background colors of the values must not match. Change 3rd or 4th parameter."
    exit 1
elif [ "$column1_background" -eq "$column1_font_color" ]; then
    echo "The font and background colors of the value names must not match. Change 1st or 2nd parameter."
    exit 1
elif [ "$column2_background" -eq "$column2_font_color" ]; then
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

declare -A color_names=(
    [1]="white"
    [2]="red"
    [3]="green"
    [4]="blue"
    [5]="purple"
    [6]="black"
)

# ANSI color codes
name_back=${back_colors[$column1_background]}
name_font=${font_colors[$column1_font_color]}
val_back=${back_colors[$column2_background]}
val_font=${font_colors[$column2_font_color]}

print_with_color() {
    awk -F' = ' \
    -v name_back="$name_back" \
    -v name_font="$name_font" \
    -v val_back="$val_back" \
    -v val_font="$val_font" \
    '{printf "\033[" name_back ";" name_font "m%s\033[0m = \033[" val_back ";" val_font "m%s\033[0m\n", $1, $2}'
}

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

print_color_scheme() {
    echo
    echo "Column 1 background = $( ((flag_default_1b)) && echo "default" || \
    echo "$column1_background" ) (${color_names[$column1_background]})"
    echo "Column 1 font color = $( ((flag_default_1f)) && echo "default" || \
    echo "$column1_font_color" ) (${color_names[$column1_font_color]})"
    echo "Column 2 background = $( ((flag_default_2b)) && echo "default" || \
    echo "$column2_background" ) (${color_names[$column2_background]})"
    echo "Column 2 font color = $( ((flag_default_2f)) && echo "default" || \
    echo "$column2_font_color" ) (${color_names[$column2_font_color]})"
}

chmod +x ./scripts/*.sh
print_sys_info
print_color_scheme