#!/bin/bash

# author: ruan-slv
# createAt: 2026-08-08
# updateAt: 2026-12-15

# List of tools who you can choose to install
tools=(
    "(0) - Exit"
    "(1) - Git"
    "(2) - Docker"
    "(3) - Wget"
    "(4) - Curl"
    "(5) - Vim"
    "(6) - Vscode"
    "(7) - Node"
    "(8) - Npm"
    "(9) - Java"
    "(10) - Flutter"
)

# Initial menu space
menu() {
  echo "*********************************************"
  echo "***               Bashub                  ***"
  echo "** Forked from DEVAPP and refact for Linux **"
  echo "*********************************************"

  for tool in "${tools[@]}"; do
    echo "$tool"
  done
}

option = -1
while [ "$option" -ne 0 ]; do
    menu
    read -r -p "Choose tool: " $option

    case $option in
        0)
            echo "Finished."
            exit 0
        ;;
        1)
            source ./git.sh
            git_installer
        ;;
    esac
done