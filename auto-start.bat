@echo off
title Scooter Shop - Desenvolvimento
color 0A

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                    🚀 SCOOTER SHOP 🚀                        ║
echo ║                                                              ║
echo ║  Iniciando servidor de desenvolvimento...                   ║
echo ║  URL: http://localhost:8080                                  ║
echo ║                                                              ║
echo ║  ⚠️  Para parar: Ctrl+C                                     ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

REM Verificar se o Node.js está instalado
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js não encontrado! Instale o Node.js primeiro.
    pause
    exit /b 1
)

REM Verificar se o npm está disponível
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm não encontrado! Verifique a instalação do Node.js.
    pause
    exit /b 1
)

REM Instalar dependências se necessário
if not exist "node_modules" (
    echo 📦 Instalando dependências...
    npm install
)

REM Abrir navegador
echo 🌐 Abrindo navegador...
start http://localhost:8080

REM Iniciar servidor
echo 🚀 Iniciando servidor...
npm run dev







