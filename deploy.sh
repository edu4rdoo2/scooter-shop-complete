#!/bin/bash

# Script de Deploy para VPS
# IP: 38.135.26.143
# Senha: octKRibY

echo "🚀 Iniciando deploy para VPS..."

# Configurações da VPS
VPS_IP="38.135.26.143"
VPS_USER="root"
VPS_PASSWORD="octKRibY"
PROJECT_NAME="scoot-shop-spark"
REMOTE_PATH="/var/www/$PROJECT_NAME"

# Build do projeto
echo "📦 Fazendo build do projeto..."
npm run build

# Verificar se o build foi bem-sucedido
if [ ! -d "dist" ]; then
    echo "❌ Erro: Build falhou!"
    exit 1
fi

echo "✅ Build concluído com sucesso!"

# Instalar sshpass se não estiver instalado
if ! command -v sshpass &> /dev/null; then
    echo "📥 Instalando sshpass..."
    if [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
        echo "⚠️  Windows detectado. Instale o sshpass manualmente ou use WSL."
        echo "💡 Alternativa: Use o comando manual abaixo:"
        echo "scp -r dist/* root@$VPS_IP:$REMOTE_PATH/"
        exit 1
    else
        sudo apt-get update && sudo apt-get install -y sshpass
    fi
fi

# Criar diretório remoto se não existir
echo "📁 Criando diretório remoto..."
sshpass -p "$VPS_PASSWORD" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_IP" "mkdir -p $REMOTE_PATH"

# Fazer upload dos arquivos
echo "⬆️  Fazendo upload dos arquivos..."
sshpass -p "$VPS_PASSWORD" scp -r -o StrictHostKeyChecking=no dist/* "$VPS_USER@$VPS_IP:$REMOTE_PATH/"

# Configurar Nginx (se necessário)
echo "⚙️  Configurando Nginx..."
sshpass -p "$VPS_PASSWORD" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_IP" "
    # Criar configuração do Nginx
    cat > /etc/nginx/sites-available/$PROJECT_NAME << 'EOF'
server {
    listen 80;
    server_name $VPS_IP;
    root $REMOTE_PATH;
    index index.html;

    location / {
        try_files \$uri \$uri/ /index.html;
    }

    # Configurações de cache
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 1y;
        add_header Cache-Control \"public, immutable\";
    }
}
EOF

    # Ativar o site
    ln -sf /etc/nginx/sites-available/$PROJECT_NAME /etc/nginx/sites-enabled/
    
    # Testar configuração do Nginx
    nginx -t
    
    # Recarregar Nginx
    systemctl reload nginx
"

echo "✅ Deploy concluído com sucesso!"
echo "🌐 Seu site está disponível em: http://$VPS_IP"
echo "🔧 Para verificar o status: ssh root@$VPS_IP 'systemctl status nginx'"








