#!/bin/bash
echo "Iniciando atualização do container do Backend..."

# 1. Buscar variáveis do SSM Parameter Store
DB_URL=$(aws ssm get-parameter --name "/devops/game-platform/DB_URL" --with-decryption --query "Parameter.Value" --output text)
ENVIRONMENT=$(aws ssm get-parameter --name "/devops/game-platform/ENVIRONMENT" --with-decryption --query "Parameter.Value" --output text)

# 2. Identificar a URL do ECR dinamicamente
AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query "Account" --output text)
AWS_REGION=$(curl -s http://169.254.169.254/latest/meta-data/placement/region) # Pega a região da própria instância
REPOSITORY_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/game-platform-backend"

# 3. Fazer login no ECR de dentro do servidor
aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${REPOSITORY_URI}

# 4. Baixar a imagem mais recente
echo "Baixando imagem mais recente do ECR..."
docker pull $REPOSITORY_URI:latest

# 5. Parar e remover o container antigo (se existir)
if [ "$(docker ps -a -q -f name=game-backend)" ]; then
    echo "Parando container antigo..."
    docker stop game-backend
    docker rm game-backend
fi

# 6. Rodar o novo container injetando as variáveis do SSM como Env do Docker
echo "Iniciando o novo container no ambiente de $ENVIRONMENT..."
docker run -d \
  --name game-backend \
  -p 8080:8080 \
  -e SPRING_DATASOURCE_URL="$DB_URL" \
  -e ENV_MODE="$ENVIRONMENT" \
  --restart unless-stopped \
  $REPOSITORY_URI:latest

echo "Limpar imagens antigas/não utilizadas para poupar espaço no disco do EC2"
docker image prune -f

echo "Deploy do Backend concluído com sucesso!"