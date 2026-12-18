#!/bin/bash

# =====================================================================
# CONFIGURAÇÃO DE SENHAS (Altere aqui se quiser!)
# =====================================================================
DB_ZABBIX_PASS="SuaSenhaSeguraAqui123"

# =====================================================================
# 1. ATUALIZAÇÃO DO SISTEMA E REPOSITÓRIOS
# =====================================================================
echo "📦 Atualizando repositórios do sistema..."
sudo apt update && sudo apt upgrade -y

# Instalar dependências básicas
sudo apt install -y software-properties-common wget gnupg2

# =====================================================================
# 2. INSTALAÇÃO DO BANCO DE DADOS (MySQL)
# =====================================================================
echo "💾 Instalando e configurando o MySQL..."
sudo apt install -y mysql-server

# Iniciar o MySQL
sudo systemctl start mysql
sudo systemctl enable mysql

# Criar banco e usuário do Zabbix com a senha definida no topo do script
sudo mysql -e "CREATE DATABASE zabbix CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;"
sudo mysql -e "CREATE USER 'zabbix'@'localhost' IDENTIFIED BY '${DB_ZABBIX_PASS}';"
sudo mysql -e "GRANT ALL PRIVILEGES ON zabbix.* TO 'zabbix'@'localhost';"
sudo mysql -e "SET GLOBAL log_bin_trust_function_creators = 1;"
sudo mysql -e "FLUSH PRIVILEGES;"

# =====================================================================
# 3. INSTALAÇÃO DO REPOSITÓRIO E PACOTES DO ZABBIX
# =====================================================================
echo "📥 Baixando e instalando pacotes do Zabbix..."

# Adiciona o repositório oficial do Zabbix 7.0 LTS
wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest+ubuntu$(lsb_release -sr)_all.deb
sudo dpkg -i zabbix-release_latest+ubuntu$(lsb_release -sr)_all.deb
sudo apt update

# Instala o servidor, interface web, agente e configurações do Apache
sudo apt install -y zabbix-server-mysql zabbix-frontend-php zabbix-apache-conf zabbix-sql-scripts zabbix-agent

# =====================================================================
# 4. IMPORTAÇÃO DAS TABELAS DO BANCO DE DADOS
# =====================================================================
echo "🗄️ Importando esquema do banco de dados (isso pode demorar um pouco)..."
zcat /usr/share/zabbix-sql-scripts/mysql/server.sql.gz | mysql -uzabbix -p"${DB_ZABBIX_PASS}" zabbix

# Desabilitar a função que permitiu a importação sem travas
sudo mysql -e "SET GLOBAL log_bin_trust_function_creators = 0;"

# =====================================================================
# 5. CONFIGURAÇÃO DA SENHA NO ARQUIVO DO ZABBIX
# =====================================================================
echo "⚙️ Configurando o arquivo zabbix_server.conf..."
sudo sed -i "s/# DBPassword=/DBPassword=${DB_ZABBIX_PASS}/" /etc/zabbix/zabbix_server.conf

# =====================================================================
# 6. REINICIALIZAÇÃO DOS SERVIÇOS
# =====================================================================
echo "🔄 Reiniciando e habilitando os serviços..."
sudo systemctl restart zabbix-server zabbix-agent apache2
sudo systemctl enable zabbix-server zabbix-agent apache2

echo "--------------------------------------------------------"
echo "🎉 Zabbix instalado com sucesso!"
echo "Acesse no navegador: http://seu_ip_ou_localhost/zabbix"
echo "A senha que você definiu para o BANCO foi: ${DB_ZABBIX_PASS}"
echo "--------------------------------------------------------"