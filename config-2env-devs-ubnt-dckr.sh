#!/bin/bash

set -e

echo "🚀 Atualizando sistema..."
sudo apt update && sudo apt upgrade -y

echo "📦 Instalando dependências..."
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

echo "🔑 Adicionando chave GPG do Docker..."
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -

echo "📁 Adicionando repositório do Docker..."
sudo add-apt-repository 
"deb [arch=amd64] https://download.docker.com/linux/ubuntu 
$(lsb_release -cs) 
stable"

echo "📥 Instalando Docker..."
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io

echo "▶️ Iniciando e habilitando Docker..."
sudo systemctl start docker
sudo systemctl enable docker

echo "👤 Adicionando usuário ao grupo docker..."
sudo usermod -aG docker $USER

echo "🔍 Verificando instalação..."
docker --version

echo "🐳 Instalando Docker Compose..."
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose

sudo chmod +x /usr/local/bin/docker-compose

echo "✔️ Versão do Docker Compose:"
docker-compose --version

echo "✅ Setup concluído! Faça logout/login para usar Docker sem sudo."

#docker pull nginx              # baixar imagem
#docker images                  # listar imagens
#docker rmi nginx               # remover imagem

#docker login
#docker tag nginx seuuser/nginx:latest
#docker push seuuser/nginx:latest
#docker pull seuuser/nginx:latest

# docker run -d -p 80:80 nginx   # rodar container
# docker ps                      # listar rodando
# docker ps -a                   # listar todos
# docker stop <id>
# docker start <id>
# docker restart <id>
# docker rm <id>                 # remover container
# docker exec -it <container> bash #Execução interativa

# -------------------------------------------------------
#docker network create minha_rede

#docker run -d \
#  --name app1 \
#  --network minha_rede \
#  nginx

#docker run -d \
#  --name app2 \
#  --network minha_rede \
#  nginx


# -------------------------------------------------------

# docker logs <container>
# docker inspect <container>
# docker stats

# docker system prune -a

# ---------------------------------------------------
# Subir app+rede
# docker network create app_net
# docker run -d --name backend --network app_net nginx
# docker run -d \
#  --name frontend \
#  -p 8080:80 \
#  --network app_net \
# nginx

# ---------------------------------------------------
# docker-compose up -d
# docker-compose down
