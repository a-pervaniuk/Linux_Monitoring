#!/bin/bash

df --block-size=1K / | grep -m 1 "/" | awk '{printf "SPACE_ROOT = %.2f MB\n", $2/1024}'
