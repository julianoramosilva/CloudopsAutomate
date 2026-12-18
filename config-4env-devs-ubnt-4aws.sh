#!/usr/bin/env bash

set -e

echo "🔄 Atualizando sistema..."
sudo apt update && sudo apt upgrade -y

echo "📦 Instalando dependências básicas..."
sudo apt install -y \
  curl \
  wget \
  git \
  unzip \
  build-essential \
  software-properties-common \
  apt-transport-https \
  ca-certificates \
  gnupg \
  lsb-release

# -------------------------
# ☕ JAVA (SDKMAN - melhor forma)
# -------------------------
echo "☕ Instalando SDKMAN..."
curl -s "https://get.sdkman.io" | bash

source "$HOME/.sdkman/bin/sdkman-init.sh"

echo "☕ Instalando Java 17 e 21..."
sdk install java 17.0.10-tem
sdk install java 21.0.2-tem

# -------------------------
# 🐳 DOCKER
# -------------------------
echo "🐳 Instalando Docker..."

sudo mkdir -p /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update

sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

sudo usermod -aG docker $USER

# -------------------------
# 🏗️ TERRAFORM
# -------------------------
echo "🏗️ Instalando Terraform..."

wget -O- https://apt.releases.hashicorp.com/gpg | \
gpg --dearmor | \
sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt update && sudo apt install -y terraform

# -------------------------
# ⚙️ ANSIBLE
# -------------------------
echo "⚙️ Instalando Ansible..."
sudo apt install -y ansible

# -------------------------
# 🟢 NODE (NVM recomendado)
# -------------------------
echo "🟢 Instalando NVM e NodeJS..."

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"

nvm install --lts
nvm use --lts

# -------------------------
# 🐍 PYTHON
# -------------------------
echo "🐍 Instalando Python..."

sudo apt install -y python3 python3-pip python3-venv

# -------------------------
# 🔧 EXTRAS ÚTEIS
# -------------------------
echo "🔧 Instalando ferramentas extras úteis..."

sudo apt install -y \
  jq \
  tree \
  htop \
  net-tools \
  fzf

# -------------------------
# 🔐 DOCKER TEST
# -------------------------
echo "🐳 Testando Docker..."
sudo docker run hello-world || true

echo "✅ Instalação concluída!"
echo "⚠️ Reinicie o sistema ou rode: newgrp docker"