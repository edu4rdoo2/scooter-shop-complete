@echo off
echo 🚀 Deploy Rapido para VPS - Scooter Shop
echo.

REM Configuracoes da VPS
set VPS_IP=38.135.26.143
set VPS_USER=root
set VPS_PASSWORD=octKRibY
set PROJECT_NAME=scoot-shop-spark
set REMOTE_PATH=/var/www/%PROJECT_NAME%

echo 📦 Fazendo build do projeto...
call npm run build

if not exist "dist" (
    echo ❌ Erro: Build falhou!
    pause
    exit /b 1
)

echo ✅ Build concluido com sucesso!

echo 📁 Criando diretorio remoto...
echo y | plink -ssh -pw %VPS_PASSWORD% %VPS_USER%@%VPS_IP% "mkdir -p %REMOTE_PATH%"

echo ⬆️  Fazendo upload dos arquivos...
pscp -pw %VPS_PASSWORD% -r dist\* %VPS_USER%@%VPS_IP%:%REMOTE_PATH%/

echo ⚙️  Configurando Nginx...
echo y | plink -ssh -pw %VPS_PASSWORD% %VPS_USER%@%VPS_IP% "cat > /etc/nginx/sites-available/%PROJECT_NAME% << 'EOF'
server {
    listen 80;
    server_name %VPS_IP%;
    root %REMOTE_PATH%;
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

echo y | plink -ssh -pw %VPS_PASSWORD% %VPS_USER%@%VPS_IP% "ln -sf /etc/nginx/sites-available/%PROJECT_NAME% /etc/nginx/sites-enabled/"
echo y | plink -ssh -pw %VPS_PASSWORD% %VPS_USER%@%VPS_IP% "nginx -t"
echo y | plink -ssh -pw %VPS_PASSWORD% %VPS_USER%@%VPS_IP% "systemctl reload nginx"

echo.
echo ✅ Deploy concluido com sucesso!
echo 🌐 Seu site esta disponivel em: http://%VPS_IP%
echo.
pause








