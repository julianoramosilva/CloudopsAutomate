#!/bin/bash

# =====================================================================
# CONFIGURAÇÃO DE SENHAS (Altere aqui se desejar!)
# =====================================================================
MYSQL_ROOT_PASS="SenhaD0Banc0_MySQL"
POSTGRES_PASS="SenhaD0Banc0_Postgres"

# Interrompe o script se algum comando falhar
set -e

echo "🔄 Atualizando a lista de pacotes do sistema..."
sudo apt update && sudo apt upgrade -y
sudo apt install -y wget curl gnupg2 software-properties-common

# =====================================================================
# 1. INSTALANDO O MYSQL
# =====================================================================
echo "🐬 Instalando o MySQL Server..."
sudo apt install -y mysql-server

echo "⚙️ Configurando a senha do usuário root do MySQL..."
sudo systemctl start mysql
# Altera a senha do root e ativa o método de autenticação por senha
sudo mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '${MYSQL_ROOT_PASS}';"
sudo mysql -e "FLUSH PRIVILEGES;"

# =====================================================================
# 2. INSTALANDO O POSTGRESQL
# =====================================================================
echo "🐘 Instalando o PostgreSQL..."
sudo apt install -y postgresql postgresql-contrib

echo "⚙️ Configurando a senha do usuário postgres..."
sudo systemctl start postgresql
# Altera a senha do usuário padrão 'postgres' no banco
sudo -u postgres psql -c "ALTER USER postgres WITH PASSWORD '${POSTGRES_PASS}';"

# =====================================================================
# 3. INSTALANDO O MONGODB (Versão Oficial)
# =====================================================================
echo "🍃 Instalando o MongoDB (Versão Comunitária)..."

# Importando a chave GPG oficial do MongoDB
curl -fsSL https://www.mongodb.org/static/pgp/server-7.0.asc | \
   sudo gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg --yes

# Adicionando o repositório oficial (Ubuntu 22.04/24.04 compatível)
echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | sudo tee /etc/packet/sources.list.d/mongodb-org-7.0.list

sudo apt update
sudo apt install -y mongodb-org

# Iniciando e habilitando o serviço
sudo systemctl start mongod
sudo systemctl enable mongod

# =====================================================================
# 4. INSTALANDO O SQLITE
# =====================================================================
echo "📁 Instalando o SQLite3..."
sudo apt install -y sqlite3

# =====================================================================
# 📊 RESUMO FINAL
# =====================================================================
echo "--------------------------------------------------------"
echo "🎉 Todos os bancos de dados foram instalados com sucesso!"
echo "--------------------------------------------------------"
echo "🔐 CREDENCIAIS DEFINIDAS:"
echo "-> MySQL (Usuário: root) | Senha: ${MYSQL_ROOT_PASS}"
echo "-> PostgreSQL (Usuário: postgres) | Senha: ${POSTGRES_PASS}"
echo ""
echo "📝 NOTAS SOBRE MONGODB E SQLITE:"
echo "-> O MongoDB por padrão vem SEM senha habilitada e ouvindo apenas no localhost."
echo "-> O SQLite é baseado em arquivos locais, não usa usuário/senha nem roda como serviço."
echo "--------------------------------------------------------"
# chmod +x instalar_bancos.sh
# sudo ./instalar_bancos.sh