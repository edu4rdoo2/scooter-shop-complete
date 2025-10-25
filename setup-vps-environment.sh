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
apt update && apt upgrade -y

echo "🔧 Instalando Node.js 18..."
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt-get install -y nodejs

echo "🌐 Instalando Nginx..."
apt-get install -y nginx

echo "📁 Criando diretório do projeto..."
mkdir -p /var/www/scoot-shop-spark
cd /var/www/scoot-shop-spark

echo "📦 Instalando dependências..."
npm install

echo "🔧 Configurando Nginx..."
cat > /etc/nginx/sites-available/scoot-shop-spark << 'EOF'
server {
    listen 80;
    server_name 38.135.26.143;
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

ln -sf /etc/nginx/sites-available/scoot-shop-spark /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default

echo "🚀 Iniciando serviços..."
systemctl enable nginx
systemctl restart nginx

echo "✅ Ambiente configurado com sucesso!"
echo ""
echo "📍 Para acessar o projeto:"
echo "   cd /var/www/scoot-shop-spark"
echo "   npm run build"
echo "   npm run dev"
echo ""
