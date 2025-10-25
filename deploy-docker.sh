#!/bin/bash

# Script de Deploy com Docker para VPS
# IP: 38.135.26.143
# Senha: octKRibY

echo "🐳 Iniciando deploy com Docker para VPS..."

# Configurações da VPS
VPS_IP="38.135.26.143"
VPS_USER="root"
VPS_PASSWORD="octKRibY"
PROJECT_NAME="scoot-shop-spark"
CONTAINER_NAME="scoot-shop-container"
IMAGE_NAME="scoot-shop:latest"

# Build da imagem Docker
echo "🔨 Fazendo build da imagem Docker..."
docker build -t $IMAGE_NAME .

# Verificar se o build foi bem-sucedido
if [ $? -ne 0 ]; then
    echo "❌ Erro: Build da imagem Docker falhou!"
    exit 1
fi

echo "✅ Imagem Docker criada com sucesso!"

# Instalar sshpass se não estiver instalado
if ! command -v sshpass &> /dev/null; then
    echo "📥 Instalando sshpass..."
    if [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
        echo "⚠️  Windows detectado. Instale o sshpass manualmente ou use WSL."
        exit 1
    else
        sudo apt-get update && sudo apt-get install -y sshpass
    fi
fi

# Salvar a imagem Docker como tar
echo "💾 Salvando imagem Docker..."
docker save $IMAGE_NAME > ${IMAGE_NAME}.tar

# Fazer upload da imagem para a VPS
echo "⬆️  Fazendo upload da imagem Docker..."
sshpass -p "$VPS_PASSWORD" scp -o StrictHostKeyChecking=no ${IMAGE_NAME}.tar "$VPS_USER@$VPS_IP:/tmp/"

# Configurar Docker na VPS
echo "⚙️  Configurando Docker na VPS..."
sshpass -p "$VPS_PASSWORD" ssh -o StrictHostKeyChecking=no "$VPS_USER@$VPS_IP" "
    # Instalar Docker se não estiver instalado
    if ! command -v docker &> /dev/null; then
        echo 'Instalando Docker...'
        curl -fsSL https://get.docker.com -o get-docker.sh
        sh get-docker.sh
        systemctl start docker
        systemctl enable docker
    fi

    # Carregar a imagem Docker
    docker load < /tmp/${IMAGE_NAME}.tar

    # Parar container existente se estiver rodando
    docker stop $CONTAINER_NAME 2>/dev/null || true
    docker rm $CONTAINER_NAME 2>/dev/null || true

    # Executar novo container
    docker run -d --name $CONTAINER_NAME -p 80:80 $IMAGE_NAME

    # Verificar se o container está rodando
    docker ps | grep $CONTAINER_NAME

    # Limpar arquivo temporário
    rm /tmp/${IMAGE_NAME}.tar
"

# Limpar arquivo local
rm ${IMAGE_NAME}.tar

echo "✅ Deploy com Docker concluído com sucesso!"
echo "🌐 Seu site está disponível em: http://$VPS_IP"
echo "🔧 Para verificar o status: ssh root@$VPS_IP 'docker ps'"








