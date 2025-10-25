# Script de Deploy para VPS - PowerShell
# IP: 38.135.26.143
# Senha: octKRibY

Write-Host "🚀 Iniciando deploy para VPS..." -ForegroundColor Green

# Configurações da VPS
$VPS_IP = "38.135.26.143"
$VPS_USER = "root"
$VPS_PASSWORD = "octKRibY"
$PROJECT_NAME = "scoot-shop-spark"
$REMOTE_PATH = "/var/www/$PROJECT_NAME"

# Build do projeto
Write-Host "📦 Fazendo build do projeto..." -ForegroundColor Yellow
npm run build

# Verificar se o build foi bem-sucedido
if (-not (Test-Path "dist")) {
    Write-Host "❌ Erro: Build falhou!" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Build concluído com sucesso!" -ForegroundColor Green

# Verificar se o PSCP está disponível (PuTTY)
if (-not (Get-Command "pscp" -ErrorAction SilentlyContinue)) {
    Write-Host "⚠️  PSCP não encontrado. Instalando PuTTY..." -ForegroundColor Yellow
    
    # Baixar e instalar PuTTY
    $puttyUrl = "https://the.earth.li/~sgtatham/putty/latest/w64/putty-64bit-0.80-installer.msi"
    $puttyInstaller = "$env:TEMP\putty-installer.msi"
    
    try {
        Invoke-WebRequest -Uri $puttyUrl -OutFile $puttyInstaller
        Start-Process msiexec.exe -ArgumentList "/i $puttyInstaller /quiet" -Wait
        Write-Host "✅ PuTTY instalado com sucesso!" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Erro ao instalar PuTTY. Instale manualmente de: https://www.putty.org/" -ForegroundColor Red
        exit 1
    }
}

# Criar diretório remoto
Write-Host "📁 Criando diretório remoto..." -ForegroundColor Yellow
$createDirCmd = "mkdir -p $REMOTE_PATH"
echo y | plink -ssh -pw $VPS_PASSWORD $VPS_USER@$VPS_IP $createDirCmd

# Fazer upload dos arquivos
Write-Host "⬆️  Fazendo upload dos arquivos..." -ForegroundColor Yellow
pscp -pw $VPS_PASSWORD -r dist/* $VPS_USER@$VPS_IP`:$REMOTE_PATH/

# Configurar Nginx
Write-Host "⚙️  Configurando Nginx..." -ForegroundColor Yellow
$nginxConfig = @"
server {
    listen 80;
    server_name $VPS_IP;
    root $REMOTE_PATH;
    index index.html;

    location / {
        try_files `$uri `$uri/ /index.html;
    }

    # Configurações de cache
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
}
"@

# Salvar configuração temporariamente
$nginxConfig | Out-File -FilePath "$env:TEMP\nginx-config.conf" -Encoding UTF8

# Upload da configuração
pscp -pw $VPS_PASSWORD "$env:TEMP\nginx-config.conf" $VPS_USER@$VPS_IP`:/etc/nginx/sites-available/$PROJECT_NAME

# Configurar e ativar o site
$nginxCommands = @(
    "ln -sf /etc/nginx/sites-available/$PROJECT_NAME /etc/nginx/sites-enabled/",
    "nginx -t",
    "systemctl reload nginx"
)

foreach ($cmd in $nginxCommands) {
    echo y | plink -ssh -pw $VPS_PASSWORD $VPS_USER@$VPS_IP $cmd
}

Write-Host "✅ Deploy concluído com sucesso!" -ForegroundColor Green
Write-Host "🌐 Seu site está disponível em: http://$VPS_IP" -ForegroundColor Cyan
Write-Host "🔧 Para verificar o status: ssh root@$VPS_IP 'systemctl status nginx'" -ForegroundColor Cyan








