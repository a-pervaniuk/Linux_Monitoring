#!/bin/bash

free -b | grep Mem: | awk '{printf "RAM_FREE = %.3f GB\n", $4/1024^3}'