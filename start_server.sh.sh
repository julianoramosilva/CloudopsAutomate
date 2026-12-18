#!/bin/bash
echo "Buscando variáveis do SSM Parameter Store..."

# Puxa os dados direto da AWS usando a IAM Role do EC2 (sem chaves hardcoded!)
export DB_URL=$(aws ssm get-parameter --name "/devops/game-platform/DB_URL" --with-decryption --query "Parameter.Value" --output text)
export ENVIRONMENT=$(aws ssm get-parameter --name "/devops/game-platform/ENVIRONMENT" --with-decryption --query "Parameter.Value" --output text)

echo "Iniciando a aplicação Java 21 no ambiente de $ENVIRONMENT..."

# Garante que a pasta existe e navega até ela
cd /home/ec2-user/game-app/

# Roda o Jar em background (nohup) liberando o pipeline para finalizar com sucesso
nohup java -jar sua-aplicacao-games.jar --spring.datasource.url=$DB_URL > app.log 2>&1 &

echo "Aplicação disparada com sucesso!"