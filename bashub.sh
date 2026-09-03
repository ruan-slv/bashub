#!/bin/bash

# author: ruan-slv
# createAt: 2026-08-08
# updateAt: 2026-08-23

cd ~
mkdir Bashub

menu() {
  echo "*********************************************"
  echo "**                Bashub                  ***"
  echo "** Forked from DEVAPP and refact for Linux **"
  echo "*********************************************"
  echo "(0) - exit"
  echo "(1) - Java JDK"
  echo "(2) - Flutter SDK"
  echo "(3) - Git + Docker"
  echo "(4) - Python"
  echo "(5) - Node.js + npm + yarn"
  echo "(6) - Android Studio + Intelij IDEA"
  echo "(7) - VScode + Zed"
  echo "(8) - Vim + NeoVim"
}

# Attribute file permission to execute all file programs
chmod +x *.sh

# Variable initialize
option=-1

# For loop as service to give the menu for users
while [ "$option" -ne 0 ]; do
    read -p "Option:" option
    case $option in
    	0) 
            echo "Stop the program..."
            exit 0
        ;;
    	1) 
            source /java/install_jdk.sh
            ./install_java_jdk
        ;;
        2)
            source /flutter/install_flutter.sh
            ./install_flutter_sdk
        ;;
        default)
            echo "Invalid option. Try again."
            menu()
        ;;
done