#!/bin/bash

# Load file to get OS setup
source /etc/os-release

# Create a directory center tools by bashub
cd ~
if [[ -d "Bashub" ]]; then
    cd ~/Bashub
else
    mkdir Bashub
    cd ~/Bashub
fi

################################################################################
# FUNCTIONS TO INSTALL SOME TOOLS                                              #
################################################################################

# Function to install git
git_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing git on Debian Packages..."
        sudo apt update -y
        sudo apt install git -y
        source ~/.bashrc
        git --version
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing git on Rhel Packages..."
        sudo dnf check-update -y
        sudo dnf install git -y
        source ~/.bashrc
        git --version
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing git on Arch Packages..."
        sudo pacman -Sy -y
        sudo pacman -S git -y
        source ~/.bashrc
        git --version
        echo "Installed!"
    else
        echo "Inválid option!"
    fi
}

# Function to install docker
docker_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing docker on Debian Packages..."
        sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-doc docker-buildx podman-docker containerd runc | cut -f1)
        # Add Docker's official GPG key:
        sudo apt update
        sudo apt install ca-certificates curl
        sudo install -m 0755 -d /etc/apt/keyrings
        sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
        sudo chmod a+r /etc/apt/keyrings/docker.asc

        # Add the repository to Apt sources
        printf 'Types: deb\nURIs: https://download.docker.com/linux/debian\nSuites: %s\nComponents: stable\nArchitectures: %s\nSigned-By: /etc/apt/keyrings/docker.asc\n' \
            "$(. /etc/os-release && echo "$VERSION_CODENAME")" \
            "$(dpkg --print-architecture)" \
            | sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null

        sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
        sudo systemctl status docker
        sudo systemctl start docker
        sudo apt update
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing docker on Rhel Packages..."
        sudo dnf remove docker docker-client docker-client-latest docker-common docker-latest docker-latest-logrotate docker-logrotate docker-engine podman runc
        sudo dnf -y install dnf-plugins-core
        sudo dnf config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo
        sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
        sudo systemctl enable --now docker
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing docker on Arch Packages..."
        wget https://download.docker.com/linux/static/stable/x86_64/docker-29.10.2.tgz -qO- | tar xvfz - docker/docker --strip-components=1
        sudo cp -rp ./docker /usr/local/bin/ && rm -r ./docker
        sudo pacman -U ./docker-desktop-x86_64.pkg.tar.zst
        sudo systemctl --user enable docker-desktop
        sudo systemctl --user start docker-desktop
        echo "Installed!"
    fi
}

# Function to install wget
wget_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing wget on Debian Packages..."
        sudo apt install wget -y
        wget --version
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing wget on Rhel Packages..."
        sudo dnf install wget -y
        wget --version
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing docker on Arch Packages..."
        sudo pacman -Sy wget -y
        wget --version
        echo "Installed!"
    fi
}

# Function to install curl
curl_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing curl on Debian Packages..."
        sudo apt update -y
        sudo apt install curl -y
        curl --version
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing curl on Debian Packages..."
        sudo dnf install curl -y
        curl --version
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing curl on Arch Packages..."
        sudo pacman -Sy curl -y
        sudo pacman -Qi curl
        curl --version
        echo "Installed!"
    fi
}

# Function to install vim
vim_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing vim on Debian Packages..."
        sudo apt install vim -y
        which vim
        vim --version
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing vim on Rhel Packages..."
        sudo dnf install vim -y
        vim --version
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing vim on Arch Packages..."
        sudo pacman -Sy vim -y
        sudo pacman -Qi vim
        vim --version
        echo "Installed!"
    fi
}

# Function to install vscode
vscode_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing vscode on Debian Packages..."
        wget https://code.visualstudio.com/thank-you?dv=linux64_deb&build=stable -O vscode.deb
        sudo dpkg -i vscode.deb -y
        source ~/.bashrc
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing vscode on Rhel Packages..."
        wget https://code.visualstudio.com/thank-you?dv=linux64_rpm&build=stable -O vscode.rpm
        sudo dnf install vscode.rpm -y
        source ~/.bashrc
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing vscode on Arch Packages..."
        sudo pacman -Syu code -y
        source ~/.bashrc
        echo "Installed!"
    fi
}

# Function to install node and npm
node_installer() {
    if [[ "$ID" == "debian" || "$ID" == "fedora" || "$ID" == "rhel" || "$ID" == "arch" ]]; then
        echo "Installing node and npm on Universal Packages..."
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
        \. "$HOME/.nvm/nvm.sh"
        nvm install 26
        source ~/.bashrc
        node -v
        npm -v
        echo "Installed!"
    fi
}

# Function to install java
java_installer() {
    read -p "Choose jdk version: (0) - jdk21 or (1) - jdk25" option
    if [[ "$ID" == "debian" ]]; then
        echo "Installing jdk on Debian Packages..."
        case $option in
            0)
                wget https://www.oracle.com/webapps/redirect/signon?nexturl=https://download.oracle.com/otn/java/jdk/21.0.13.1%2B4/483a9ed949254184ae1e18d516d85ed6/jdk-21.0.13.1_linux-x64_bin.deb -O jdk21.deb
                sudo dpkg -i jdk21.deb -y
            ;;
            1)
                wget https://download.oracle.com/java/25/latest/jdk-25_linux-x64_bin.deb -O jdk25.deb
                sudo dpkg -i jdk25.deb -y
            ;;
            *)
                echo "Inválid option."
                exit 1
            ;;
        esac
        source ~/.bashrc
        java --version
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing jdk on Rhel Packages..."
        case $option in
            0)
                wget https://www.oracle.com/webapps/redirect/signon?nexturl=https://download.oracle.com/otn/java/jdk/21.0.13.1%2B4/483a9ed949254184ae1e18d516d85ed6/jdk-21.0.13.1_linux-x64_bin.rpm -O jdk21.rpm
                sudo dnf install jdk21.rpm -y
            ;;
            1)
                wget https://download.oracle.com/java/25/latest/jdk-25_linux-x64_bin.rpm -O jdk25.rpm
                sudo dnf install jdk25.rpm -y
            ;;
            *)
                echo "Inválid option."
                exit 1
            ;;
        esac
        source ~/.bashrc
        java --version
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing jdk on Arch Packages..."
        case $option in
            0)
                sudo pacman -Syu jdk21-openjdk -y
            ;;
            1)
                sudo pacman -Syu jdk25-openjdk -y
            ;;
            *)
                echo "Inválid option."
                exit 1
            ;;
        esac
        source ~/.bashrc
        java --version
        echo "Installed!"
    fi
}

# Function to install flutter
flutter_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing flutter on Debian Packages..."
        sudo apt update -y && sudo apt upgrade -y
        sudo apt install -y curl git unzip xz-utils zip libglu1-mesa -y
        wget https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.7/android-studio-rabbit3-patch1-linux.tar.gz -O android_studio.tar.xz
        wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.50.3-stable.tar.xz -O flutter.tar.xz
        tar -xf android_studio.tar.xz
        tar -xf flutter.tar.xz
        echo 'export PATH="$HOME/Bashub/flutter/bin:$PATH"' >> ~/.bashrc
        source ~/.bashrc
        dart --version
        flutter --version
        flutter doctor
        echo "Installed!"
    elif [[ "$ID" == "fedora" || "$ID" == "rhel" ]]; then
        echo "Installing flutter on Rhel Packages..."
        sudo dnf upgrade -y
        sudo dnf install -y curl git unzip xz zip mesa-libGLU
        wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.50.3-stable.tar.xz -O flutter.tar.xz
        tar -xf flutter.tar.xz
        echo 'export PATH="$HOME/Bashub/flutter/bin:$PATH"' >> ~/.bashrc
        echo "Installed!"
    elif [[ "$ID" == "arch" ]]; then
        echo "Installing flutter on Arch Packages..."
        sudo pacman -Syu
        sudo pacman -S --needed curl git unzip xz zip glu
        wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.50.3-stable.tar.xz -O flutter.tar.xz
        tar -xf flutter.tar.xz
        echo 'export PATH="$HOME/Bashub/flutter/bin:$PATH"' >> ~/.bashrc
        echo "Installed!"
    fi
}

# Function to install code lite
code_lite_installer() {
    if [[ "$ID" == "debian" ]]; then
        echo "Installing code lite on Debian Packages..."
        sudo apt update
        sudo apt install build-essential git cmake libgtk-3-dev libssh-dev libsqlite3-dev libmariadb-dev libpq-dev libpcre2-dev bison flex universal-ctags libgl-dev libglew-dev fonts-noto
        sudo fc-cache -fv
        git clone https://github.com/eranif/codelite.git
        cd codelite
        git submodule update --init --recursive
        ./build.sh
        echo "Installed!"
    else
        echo "Inválid OS."
        exit 1
    fi
}

# Function to install dbeaver community
dbeaver_installer() {
    sudo wget -q -O - https://dbeaver.io/debs/dbeaver.gpg.key | sudo gpg --dearmor -o /usr/share/keyrings/dbeaver.gpg.key
    echo "deb [signed-by=/usr/share/keyrings/dbeaver.gpg.key] https://dbeaver.io/debs/dbeaver-ce /" | sudo tee /etc/apt/sources.list.d/dbeaver.list
    sudo apt-get update -y && sudo apt-get install dbeaver-ce -y
}

# Function to install all tools options
install_all_tools() {
    # Execute all function to install tools
    git_installer
    docker_installer
    wget_installer
    curl_installer
    vim_installer
    vscode_installer
    node_installer
    java_installer
    flutter_installer
    code_lite_installer
}

################################################################################

# List of options who user can choose
actions=(
    "[0] - Exit"
    "[1] - Install"
)

# List of tools who you can choose to install
tools=(
    "(0)  - Exit"
    "(1)  - Git"
    "(2)  - Docker"
    "(3)  - Wget"
    "(4)  - Curl"
    "(5)  - Vim"
    "(6)  - Vscode"
    "(7)  - NVM, Node e Npm"
    "(8)  - Java"
    "(9)  - Flutter"
    "(10) - Code lite"
    "(11) - Install all tools"
)

# Initial menu space
menu() {
  echo "*********************************************"
  echo "***               Bashub                  ***"
  echo "** Forked from DEVAPP and refact for Linux **"
  echo "**  https://github.com/rfdouro/DEVAPP.git  **"
  echo "*********************************************"

  for action in "${actions[@]}"; do
    echo "$action"
  done
}

# Submenu option tool
submenu() {
    echo "*********************************************"
    echo "***               Tools                   ***"
    echo "**   Some option to install many tools     **"
    echo "*********************************************"

    for tool in "${tools[@]}"; do
        echo "$tool"
    done
}

while true; do
    menu
    read -r -p "Choose action who you want: " action

    if [[ ! "$action" =~ ^[0-3]+$ ]]; then
        echo "Choose numbers only (0-3)."
        continue
    fi

    case $option in
        0)
            echo "Finished!"
            exit 0
        ;;
        1)
            submenu
            read -r -p "Choose tool who you want: " tool

            if [[ ! "$tool" =~ ^[0-9]+$ ]]; then
                echo "Choose numbers only (0-9)."
                continue
            fi

            case $tool in
                0)  echo "Finished!" && exit 0  ;;
                1)  git_installer               ;;
                2)  docker_installer            ;;
                3)  wget_installer              ;;
                4)  curl_installer              ;;
                5)  vim_installer               ;;
                6)  vscode_installer            ;;
                7)  node_installer              ;;
                8)  java_installer              ;;
                9)  flutter_installer           ;;
                10) code_lite_installer         ;;
                11) install_all_tools           ;;
            esac
        ;;
    esac
done