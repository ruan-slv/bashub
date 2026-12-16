#!/usr/bin/bash

source ~/etc/os-release

git_installer() {
    if [[ "$ID" -eq "debian" ]]; then
        echo "Installing git on Debian Packages..."
        sudo apt-get update -y
        sudo apt-get install git -y
        source ~/.bashrc
        git --version
        echo "Installed!"
    elif [[ "$ID" -eq "fedora\rhel" ]]; then
        echo "Installing git on Fedora Packages..."
        sudo dnf check-update -y
        sudo dnf install git -y
        source ~/.bashrc
        git --version
        echo "Installed!"
    elif [[ "$ID" -eq "arch" ]]; then
        echo "Installing git on Arch Packages..."
        sudo packman -Sy -y
        sudo pacman -S git -y
        source ~/.bashrc
        git --version
        echo "Installed!"
    else
        echo "Inválid option!"
    fi
}