#!/bin/bash

os=$(hostnamectl | awk -F': ' '/Operating System:/ {print $2}')
echo "OS = $os"