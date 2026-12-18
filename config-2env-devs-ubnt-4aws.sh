#!/bin/bash

# Interrompe o script se algum comando falhar
set -e

echo "🚀 Iniciando a preparação do seu ambiente de desenvolvimento no Ubuntu!"
sudo apt update && sudo apt upgrade -y

# --------------------------------------------------------
# 1. Dependências Básicas
# --------------------------------------------------------
echo "📦 Instalando ferramentas básicas (curl, git, wget)..."
sudo apt install -y curl git wget unzip software-properties-common apt-transport-https ca-certificates gnupg lsb-release

# --------------------------------------------------------
# 2. Docker
# --------------------------------------------------------
echo "🐳 Instalando o Docker..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Adicionando seu usuário ao grupo do docker para não precisar usar 'sudo docker'
sudo usermod -aG docker $USER
echo "⚠️  Nota: Para rodar o Docker sem 'sudo', você precisará reiniciar sua sessão após o script terminar."

# --------------------------------------------------------
# 3. Terraform
# --------------------------------------------------------
echo "🏗️ Instalando o Terraform..."
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com/ubuntu $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt install -y terraform

# --------------------------------------------------------
# 4. Ansible
# --------------------------------------------------------
echo "🤖 Instalando o Ansible..."
sudo apt install -y ansible

# --------------------------------------------------------
# 5. Python e Pip
# --------------------------------------------------------
echo "🐍 Instalando Python3 e Pip..."
sudo apt install -y python3 python3-pip python3-venv

# --------------------------------------------------------
# 6. AWS CLI (Essencial para o Terraform)
# --------------------------------------------------------
echo "☁️ Instalando AWS CLI..."
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip -q awscliv2.zip
sudo ./aws/install
rm -rf aws awscliv2.zip

# --------------------------------------------------------
# 7. NVM e Node.js (Para o seu Frontend React)
# --------------------------------------------------------
echo "🟢 Instalando o NVM (Node Version Manager)..."
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

# --------------------------------------------------------
# 8. SDKMAN! e Java 17 / 21
# --------------------------------------------------------
echo "☕ Instalando o SDKMAN! (Para gerenciar versões do Java)..."
curl -s "https://get.sdkman.io" | bash

echo "🎉 Script finalizado com sucesso!"
echo "👉 IMPORTANTE: Para carregar o NVM e o SDKMAN agora, rode o seguinte comando no terminal:"
echo "   source ~/.bashrc  (ou source ~/.zshrc se usar Zsh)"


#
# chmod +x setup.sh
#./setup.sh
# source ~/.bashrc
# nvm install --lts  # Instala a versão estável mais recente do Node
# sdk install java 17.0.10-tem
# sdk install java 21.0.2-tem
# sdk use java 17.0.10-tem