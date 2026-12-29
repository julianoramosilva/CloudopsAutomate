# Atualiza os pacotes e instala o Docker
sudo yum update -y
sudo yum install docker -y

# Inicializa o serviço do Docker e ativa na inicialização do sistema
sudo systemctl start docker
sudo systemctl enable docker

# Adiciona o usuário ec2-user ao grupo docker para não precisar usar 'sudo' em todo comando
sudo usermod -aG docker ec2-user