#!/bin/bash
# author: ruan-slv
# date: 2026-08-08
# Attribute file permission to execute others file programs
chmod +x ./menu.sh
chmod +x ./installJDK.sh
chmod +x ./bashub.sh
# Load files
source ./menu.sh
# Variable initialize
option=-1
# For loop as service to give the menu for users
while [ "$option" -ne 0 ]; do
    read -p "Option:" option
    case $option in
    	0) echo "Stop the program..." && exit 0;;
    	1) source ./installJDK.sh && ./installJDK;;
done