#!/bin/bash
# author: ruan-slv
# date: 2026-08-09
# Load the OS information
source /etc/os-release
# Exception message failed instalation
exception = "Failed during the JDK installation."
# Function to install JDK for Java or Kotlin
installJDK() {
	if [[ echo "$ID_LIKE" | grep -q "ubuntu\debian" ]]; then
		echo "Installing JDK on Debian package manager..."
		wget -c -P ~/Downloads/ https://download.oracle.com/java/25/latest/jdk-25_linux-x64_bin.deb
		cd ~/Downloads/
		file = "jdk-25_linux-x64_bin.deb"
		if [[ -f "$file" ]]; then
			sudo dpkg -i $file
			exit 0
		else
			echo $exception && exit 1
		fi
	elif [[ echo "$ID_LIKE" | grep -q "fedora\rhel" ]]; then
		echo "Installing JDK on Fedora package manager..."
		wget -c -P ~/Downloads/ https://download.oracle.com/java/25/latest/jdk-25_linux-x64_bin.rpm
		cd ~/Downloads/
		file = "jdk-25_linux-x64_bin.rpm"
		if [[ -f "$file" ]]; then
			sudo dpkg -i $file
			exit 0
		else
			echo $exception && exit 1
		fi
	fi
}