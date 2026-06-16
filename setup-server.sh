#!/bin/bash

set -e  #   

echo "   ..."

#   
GREEN='\033[0;32m'
NC='\033[0m' # No Color

echo_step() {
    echo -e "${GREEN} $1${NC}"
}

# 1.  
echo_step " ..."
sudo apt update && sudo apt upgrade -y

# 2.  Docker
echo_step " Docker..."
if ! command -v docker &> /dev/null; then
    sudo apt-get install -y ca-certificates curl
    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
    sudo chmod a+r /etc/apt/keyrings/docker.asc
    
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
      $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
      sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    
    sudo apt-get update
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    
    echo " Docker "
    sudo docker run hello-world
else
    echo " Docker  "
fi

# 3.  UFW
echo_step " ..."
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

if sudo ufw status | grep -q "inactive"; then
    sudo ufw --force enable
    echo " UFW "
else
    echo " UFW  "
fi

# 4.  Git
echo_step " Git..."
if ! command -v git &> /dev/null; then
    sudo apt install -y git
    echo " Git "
else
    echo " Git  "
fi

echo ""
echo "  !"
echo "IP : $(curl -s ifconfig.me)"
