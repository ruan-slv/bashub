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
        sudo apt-get update -y && sudo apt-get upgrade -y
        sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa
        if [[ -f "Bashub" ]]; then
            cd ~/Bashub
            echo "Installing Flutter SDK on Debian package manager..."
            wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.47.2-stable.tar.xz
            tar -xf flutter_linux_3.47.2-stable.tar.xz
            echo 'export PATH="$HOME/Bashub/flutter/bin:$PATH"' >> ~/.bashrc
        fi
    elif [[ echo "$ID" | grep -q "fedora\rhel" ]]; then
        echo "Installing Flutter SDK on Fedora package manager..."
    else
        echo $exception
        exit 1
    fi
}