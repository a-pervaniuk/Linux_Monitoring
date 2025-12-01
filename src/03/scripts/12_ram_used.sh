#!/bin/bash

free -b | grep Mem: | awk '{printf "RAM_USED = %.3f GB\n", $3/1024^3}'