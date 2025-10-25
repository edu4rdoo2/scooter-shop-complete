@echo off
title Movendo projeto Scooter Shop para VPS
color 0A

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                    🚀 MOVENDO PROJETO 🚀                    ║
echo ║                                                              ║
echo ║  Transferindo Scooter Shop para VPS Ubuntu 22               ║
echo ║  VPS: 38.135.26.143                                         ║
echo ║                                                              ║
echo ║  ⚠️  Digite a senha quando solicitado: octKRibY              ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo 📦 Criando diretório na VPS...
ssh vps-ubuntu "mkdir -p /var/www/scoot-shop-spark"

echo 📁 Transferindo arquivos do projeto...
echo    - package.json
echo    - src/
echo    - public/
echo    - index.html
echo    - vite.config.ts
echo    - tailwind.config.ts
echo    - tsconfig.json
echo    - components.json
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

echo ✅ Arquivos transferidos com sucesso!
echo.
echo 🔧 Configurando ambiente na VPS...
ssh vps-ubuntu "cd /var/www/scoot-shop-spark && apt update && curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && apt-get install -y nodejs && npm install"

echo 🚀 Projeto movido com sucesso!
echo.
echo 📍 Para acessar o projeto na VPS:
echo    ssh vps-ubuntu
echo    cd /var/www/scoot-shop-spark
echo    npm run dev
echo.
pause
