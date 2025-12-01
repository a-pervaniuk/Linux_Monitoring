#!/bin/bash

df --block-size=1K / | grep -m 1 "/" | awk '{printf "SPACE_ROOT_FREE = %.2f MB\n", $4/1024}'
