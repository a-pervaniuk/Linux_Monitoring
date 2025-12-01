#!/bin/bash

gtw=$(ip route show default | awk '{print $3}')
echo "GATEWAY = $gtw"