@echo off
title Executando comandos na VPS Ubuntu 22
color 0A

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                    🐧 UBUNTU 22 VPS 🐧                      ║
echo ║                                                              ║
echo ║  Executando comandos na VPS: 38.135.26.143                   ║
echo ║                                                              ║
echo ║  ⚠️  Digite a senha quando solicitado: octKRibY              ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo 🔐 Conectando na VPS...
echo 📋 Comandos que serão executados:
echo   1. Atualizar sistema
echo   2. Instalar Node.js
echo   3. Instalar Nginx
echo   4. Configurar projeto
echo.

ssh root@38.135.26.143 "apt update && apt upgrade -y && curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && apt-get install -y nodejs nginx && systemctl enable nginx && systemctl start nginx"







