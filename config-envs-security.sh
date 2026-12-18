#!/bin/bash

# Interrompe o script se algum comando falhar
set -e

echo "🔐 Iniciando a atualização e reforço de segurança..."

# =====================================================================
# 1. ATUALIZAÇÃO COMPLETA DO SISTEMA
# =====================================================================
echo "📦 1/4 - Atualizando repositórios e pacotes existentes..."
sudo apt update && sudo apt upgrade -y
sudo apt dist-upgrade -y
sudo apt autoremove -y

# =====================================================================
# 2. CONFIGURAÇÃO DO FIREWALL (UFW)
# =====================================================================
echo "🧱 2/4 - Configurando o Firewall Padrão (UFW)..."

# Garante que o UFW está instalado
sudo apt install -y ufw

# Regra padrão: Bloqueia tudo o que entra, permite tudo o que sai
sudo ufw default deny incoming
sudo ufw default allow outgoing

# PERMISSÕES CRUCIAL: Abre a porta do SSH para você não perder o acesso remoto!
# Se você usa outra porta além da 22, mude aqui.
sudo ufw allow ssh

# Se for Ubuntu Desktop e você quiser usar impressora/rede local, descomente a linha abaixo:
# sudo ufw allow in to 224.0.0.251

# Ativa o firewall
echo "y" | sudo ufw enable

# =====================================================================
# 3. PROTEÇÃO CONTRA FORÇA BRUTA (FAIL2BAN)
# =====================================================================
echo "🛡️ 3/4 - Instalando e configurando o Fail2Ban..."
# O Fail2ban monitora tentativas de login erradas e bane o IP do atacante temporariamente

sudo apt install -y fail2ban
sudo systemctl start fail2ban
sudo systemctl enable fail2ban

# =====================================================================
# 4. ATUALIZAÇÕES AUTOMÁTICAS DE SEGURANÇA
# =====================================================================
echo "🤖 4/4 - Configurando atualizações automáticas de segurança..."
sudo apt install -y unattended-upgrades

# Ativa as atualizações sem precisar de intervenção humana
sudo dpkg-reconfigure -plow unattended-upgrades

# =====================================================================
# 🎉 RESUMO
# =====================================================================
echo "--------------------------------------------------------"
echo "✅ Camada de segurança básica aplicada com sucesso!"
echo "--------------------------------------------------------"
echo "Status do Firewall:"
sudo ufw status verbose