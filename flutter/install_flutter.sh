#!/bin/bash

# author: ruan-slv
# createAt: 2026-08-08
# updateAt: 2026-08-23

# Load the OS information
source /etc/os-release

# Exception message failed instalation
exception = "Failed during the Flutter/SDK installation."

# Function to install Flutter SDK
install_flutter_sdk() {
    if [[ echo "$ID" | grep -q "ubuntu\debian" ]]; then
        echo "Installing Flutter SDK on Debian package manager..."
    elif [[ echo "$ID" | grep -q "fedora\rhel" ]]; then
        echo "Installing Flutter SDK on Fedora package manager..."
    else
        echo $exception
        exit 1
    fi
}