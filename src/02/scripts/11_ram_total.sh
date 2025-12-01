#!/bin/bash

free -b | grep Mem: | awk '{printf "RAM_TOTAL = %.3f GB\n", $2/1024^3}'