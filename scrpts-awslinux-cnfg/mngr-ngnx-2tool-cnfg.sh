#!/usr/bin/env bash
set -euo pipefail

export NVM_DIR="$HOME/.nvm"

if [ ! -d "$NVM_DIR" ]; then
  echo "=== Instalando NVM ==="
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
fi

# Carrega o NVM na sessão atual
# shellcheck source=/dev/null
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

echo "=== Instalando última versão LTS do Node.js ==="
nvm install --lts
nvm use --lts
nvm alias default 'lts/*'

echo "=== Instalando PM2 globalmente ==="
npm install -g pm2

echo "=== Configurando PM2 para iniciar no boot ==="
pm2 startup systemd -u "$USER" --hp "$HOME" | tail -n 1 | bash || true
pm2 save

echo "Node: $(node -v) | NPM: $(npm -v) | PM2: $(pm2 -v)"