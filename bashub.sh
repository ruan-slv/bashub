#!/bin/bash

# Chamada do arquivo de menu
source ./menu.sh

install_dbeaver() {
  # Checar SO do dispositivo do usuário
  # Debian: sudo dpkg -i dbeaver-<version>.deb
  # Red Hat: sudo rpm -ivh dbeaver-<version>.rpm
  if [ -f /etc/os-release ]; then
    . /etc/os-release
    case "$ID" in
    debian | ubuntu)
      echo "Install DBeaver on $PRETTY_NAME"
      wget -c https://github.com/dbeaver/dbeaver/releases/download/26.1.2/dbeaver-ce-26.1.2-linux-x86_64.deb -P ./
      sudo dpkg -i dbeaver-ce-26.1.2-linux-x86_64.deb
      sudo apt-get install -f
      ;;
    redhat | fedora)
      echo "Install DBeaver on $PRETTY_NAME"
      wget -c https://github.com/dbeaver/dbeaver/releases/download/26.1.2/dbeaver-ce-26.1.2-linux-x86_64.rpm -P ./
      sudo dnf install ./dbeaver-ce-26.1.2-linux-x86_64.rpm
      ;;
    esac
  fi
}

install_git() {
  package=apt-get
  if [ -f /etc/os-release ]; then
    . /etc/os-release

    case "$ID" in
    debian | ubuntu)
      echo "Install Git on $PRETTY_NAME"
      sudo $package install git -y
      echo "Successfully installed tools."
      ;;
    redhat | fedora)
      echo "Install Git on $PRETTY_NAME"
      package=dnf
      sudo $package install git -y
      echo "Successfully installed tools."
      ;;
    esac
  fi
}

# Inicialização com valor direfente de 0 (Encerramento do programa)
option=-1

# Executa a aplicação até que o usuário encerre
while [ "$option" -ne 0 ]; do
  menu
  read -p "Opção: " option

  # Checagem de instrução
  case $option in
  0) echo "Encerrando programa..." && exit 0 ;;
  1) install_dbeaver ;;
  2) install_git ;;
  *) echo "Opção inválida!" ;;
  esac
done
