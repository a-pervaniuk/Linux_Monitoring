#!/bin/bash

chmod +x ./scripts/*.sh

print_sys_info() {
    ./scripts/1_hostname.sh
    ./scripts/2_timezone.sh
    ./scripts/3_user.sh
    ./scripts/4_os.sh
    ./scripts/5_date.sh
    ./scripts/6_uptime.sh
    ./scripts/7_uptime_sec.sh
    ./scripts/8_ip.sh
    ./scripts/9_mask.sh
    ./scripts/10_gateway.sh
    ./scripts/11_ram_total.sh
    ./scripts/12_ram_used.sh
    ./scripts/13_ram_free.sh
    ./scripts/14_space_root.sh
    ./scripts/15_space_root_used.sh
    ./scripts/16_space_root_free.sh
}

print_sys_info

read -p "Write the data to a file? (Y/N):" answer

#DD_MM_YY_HH_MM_SS.status
if [[ "$answer" =~ ^[Yy]$ ]]; then
    filename=$(date '+%d_%m_%y_%H_%M_%S.status')
    print_sys_info > $filename
    echo "System info has been saved to $filename"
else
    echo "System info has not been saved."
fi