#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. Atualizando pacotes do Amazon Linux ==="
sudo dnf update -y

echo "=== 2. Instalando ferramentas essenciais ==="
sudo dnf install -y git curl wget tar gzip gcc-c++ make openssl-devel nginx

echo "=== 3. Configurando Swap de 2GB (se ainda não existir) ==="
if [ ! -f /swapfile ]; then
  sudo fallocate -l 2G /swapfile
  sudo chmod 600 /swapfile
  sudo mkswap /swapfile
  sudo swapon /swapfile
  echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
fi

echo "=== 4. Ajustando parâmetros de rede e limites de arquivos ==="
cat << 'EOF' | sudo tee /etc/sysctl.d/99-nodejs-tuning.conf
net.core.somaxconn = 1024
net.ipv4.tcp_tw_reuse = 1
vm.swappiness = 10
EOF
sudo sysctl --system

echo "=== Base atualizada com sucesso ==="