#!/bin/bash
# Busca as variáveis do SSM e exporta para o ambiente do Linux
export DB_URL=$(aws ssm get-parameter --name "/devops/game-platform/DB_URL" --with-decryption --query "Parameter.Value" --output text)
export GAME_API_KEY=$(aws ssm get-parameter --name "/devops/game-platform/GAME_API_KEY" --with-decryption --query "Parameter.Value" --output text)

# Roda a aplicação Java 21 com as variáveis injetadas
nohup java -jar /home/ec2-user/app/sua-app.jar > /home/ec2-user/app/app.log 2>&1 &