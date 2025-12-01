#!/bin/bash

df --block-size=1K / | grep -m 1 "/" | awk '{printf "SPACE_ROOT_USED = %.2f MB\n", $3/1024}'
