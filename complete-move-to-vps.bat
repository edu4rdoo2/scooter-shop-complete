@echo off
title Movendo e configurando projeto completo na VPS
color 0A

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                    🚀 MOVE COMPLETO 🚀                      ║
echo ║                                                              ║
echo ║  Movendo Scooter Shop para VPS Ubuntu 22                    ║
echo ║  VPS: 38.135.26.143                                         ║
echo ║                                                              ║
echo ║  ⚠️  Digite a senha quando solicitado: octKRibY              ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo 📦 Passo 1: Criando diretório na VPS...
ssh vps-ubuntu "mkdir -p /var/www/scoot-shop-spark"

echo 📁 Passo 2: Transferindo arquivos do projeto...
echo    - package.json
echo    - src/
echo    - public/
echo    - index.html
echo    - vite.config.ts
echo    - tailwind.config.ts
echo    - tsconfig.json
echo    - components.json
echo    - postcss.config.js
echo    - eslint.config.js
echo.

REM Transferir arquivos principais
scp -r package.json vps-ubuntu:/var/www/scoot-shop-spark/
scp -r src/ vps-ubuntu:/var/www/scoot-shop-spark/
scp -r public/ vps-ubuntu:/var/www/scoot-shop-spark/
scp index.html vps-ubuntu:/var/www/scoot-shop-spark/
scp vite.config.ts vps-ubuntu:/var/www/scoot-shop-spark/
scp tailwind.config.ts vps-ubuntu:/var/www/scoot-shop-spark/
scp tsconfig.json vps-ubuntu:/var/www/scoot-shop-spark/
scp tsconfig.app.json vps-ubuntu:/var/www/scoot-shop-spark/
scp tsconfig.node.json vps-ubuntu:/var/www/scoot-shop-spark/
scp components.json vps-ubuntu:/var/www/scoot-shop-spark/
scp postcss.config.js vps-ubuntu:/var/www/scoot-shop-spark/
scp eslint.config.js vps-ubuntu:/var/www/scoot-shop-spark/

echo ✅ Arquivos transferidos!

echo 🔧 Passo 3: Configurando ambiente na VPS...
ssh vps-ubuntu "cd /var/www/scoot-shop-spark && apt update && curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && apt-get install -y nodejs nginx && npm install"

echo 🌐 Passo 4: Configurando Nginx...
ssh vps-ubuntu "cat > /etc/nginx/sites-available/scoot-shop-spark << 'EOF'
server {
    listen 80;
    server_name 38.135.26.143;
    root /var/www/scoot-shop-spark/dist;
    index index.html;

    location / {
        try_files \$uri \$uri/ /index.html;
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 1y;
        add_header Cache-Control \"public, immutable\";
    }
}
EOF"

ssh vps-ubuntu "ln -sf /etc/nginx/sites-available/scoot-shop-spark /etc/nginx/sites-enabled/ && rm -f /etc/nginx/sites-enabled/default && systemctl enable nginx && systemctl restart nginx"

echo 🚀 Passo 5: Build do projeto...
ssh vps-ubuntu "cd /var/www/scoot-shop-spark && npm run build"

echo ✅ Projeto movido e configurado com sucesso!
echo.
echo 📍 Para acessar o projeto:
echo    🌐 URL: http://38.135.26.143
echo    🔧 SSH: ssh vps-ubuntu
echo    📁 Dir: cd /var/www/scoot-shop-spark
echo.
pause
