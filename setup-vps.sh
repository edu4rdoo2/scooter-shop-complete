#!/bin/bash

# 🐧 Configurando ambiente Ubuntu 22 para Scooter Shop
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                    🐧 CONFIGURANDO VPS 🐧                   ║"
echo "║                                                              ║"
echo "║  Configurando ambiente para Scooter Shop                    ║"
echo "║  Ubuntu 22.04 LTS                                           ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

echo "📦 Atualizando sistema..."
sudo apt update && sudo apt upgrade -y

echo "🔧 Verificando Node.js..."
if ! command -v node &> /dev/null; then
    echo "📦 Instalando Node.js 18..."
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo bash -
    sudo apt-get install -y nodejs
else
    echo "✅ Node.js já está instalado: $(node --version)"
fi

echo "🌐 Verificando Nginx..."
if ! command -v nginx &> /dev/null; then
    echo "📦 Instalando Nginx..."
    sudo apt-get install -y nginx
else
    echo "✅ Nginx já está instalado: $(nginx -v 2>&1)"
fi

echo "📁 Verificando diretório do projeto..."
pwd
ls -la

echo "📦 Instalando dependências do projeto..."
npm install

echo "🔧 Configurando Nginx..."
sudo tee /etc/nginx/sites-available/scoot-shop-spark > /dev/null << 'EOF'
server {
    listen 80;
    server_name _;
    root /var/www/scoot-shop-spark/dist;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
}
EOF

sudo ln -sf /etc/nginx/sites-available/scoot-shop-spark /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default

echo "🚀 Iniciando serviços..."
sudo systemctl enable nginx
sudo systemctl restart nginx

echo "🏗️ Fazendo build do projeto..."
npm run build

echo "✅ Ambiente configurado com sucesso!"
echo ""
echo "📍 Para acessar o projeto:"
echo "   🌐 URL: http://38.135.26.143"
echo "   📁 Diretório: $(pwd)"
echo "   🔧 Comandos:"
echo "      npm run dev    # Desenvolvimento"
echo "      npm run build  # Produção"
echo ""
