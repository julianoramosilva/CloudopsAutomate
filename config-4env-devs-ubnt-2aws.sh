#!/usr/bin/env bash
set -e

echo "🚀 Iniciando setup PRO..."

# -------------------------
# 🔄 UPDATE
# -------------------------
sudo apt update && sudo apt upgrade -y

# -------------------------
# 📦 BASE
# -------------------------
sudo apt install -y \
  curl wget git unzip build-essential \
  software-properties-common apt-transport-https \
  ca-certificates gnupg lsb-release \
  jq tree htop net-tools fzf

# -------------------------
# ☕ SDKMAN + JAVA
# -------------------------
echo "☕ SDKMAN + Java..."

curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"

sdk install java 17.0.10-tem
sdk install java 21.0.2-tem
sdk default java 21.0.2-tem

# -------------------------
# 🐳 DOCKER
# -------------------------
echo "🐳 Docker..."

sudo mkdir -p /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo \
"deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update

sudo apt install -y docker-ce docker-ce-cli containerd.io \
docker-buildx-plugin docker-compose-plugin

sudo usermod -aG docker $USER

# -------------------------
# 🏗️ TERRAFORM
# -------------------------
echo "🏗️ Terraform..."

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
sudo apt install -y ansible

# -------------------------
# 🟢 NODE (NVM)
# -------------------------
echo "🟢 Node..."

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"

nvm install --lts
nvm alias default 'lts/*'

# -------------------------
# 🐍 PYTHON
# -------------------------
sudo apt install -y python3 python3-pip python3-venv pipx

pipx ensurepath

# -------------------------
# ☸️ KUBERNETES (kubectl)
# -------------------------
echo "☸️ kubectl..."

curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key | \
sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] \
https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /' | \
sudo tee /etc/apt/sources.list.d/kubernetes.list

sudo apt update && sudo apt install -y kubectl

# -------------------------
# ☸️ K3D (Kubernetes local leve)
# -------------------------
echo "☸️ k3d..."

curl -s https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash

# -------------------------
# ⛵ HELM
# -------------------------
echo "⛵ Helm..."

curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# -------------------------
# 🔐 CLOUD CLIs
# -------------------------
echo "☁️ Cloud CLIs..."

# AWS CLI
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

# Azure CLI
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# -------------------------
# 🐙 GITHUB CLI
# -------------------------
echo "🐙 GitHub CLI..."

curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | \
sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg

sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg

echo "deb [arch=$(dpkg --print-architecture) \
signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] \
https://cli.github.com/packages stable main" | \
sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null

sudo apt update && sudo apt install -y gh

# -------------------------
# 🧠 DEV TOOLS
# -------------------------
echo "🧠 Ferramentas úteis..."

# bat (cat melhorado)
sudo apt install -y bat

# ripgrep
sudo apt install -y ripgrep

# lazygit
LAZYGIT_VERSION="0.41.0"
curl -Lo lazygit.tar.gz \
https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz

tar xf lazygit.tar.gz lazygit
sudo install lazygit /usr/local/bin

# -------------------------
# 💻 ZSH + OH MY ZSH
# -------------------------
echo "💻 ZSH..."

sudo apt install -y zsh

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# -------------------------
# 🐳 TESTE FINAL
# -------------------------
sudo docker run hello-world || true

echo ""
echo "✅ Setup PRO concluído!"
echo "⚠️ Rode: newgrp docker"
echo "⚠️ Ou reinicie o sistema"