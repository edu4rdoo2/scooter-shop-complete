# 🚀 Instruções de Deploy para VPS

## 📋 Informações da VPS
- **IP**: 38.135.26.143
- **Usuário**: root
- **Senha**: octKRibY

## 🛠️ Opções de Deploy

### 1. Deploy Simples (Recomendado)

#### Para Windows (PowerShell):
```powershell
# Executar o script de deploy
.\deploy.ps1
```

#### Para Linux/Mac:
```bash
# Tornar o script executável
chmod +x deploy.sh

# Executar o deploy
./deploy.sh
```

### 2. Deploy com Docker

```bash
# Tornar o script executável
chmod +x deploy-docker.sh

# Executar o deploy com Docker
./deploy-docker.sh
```

### 3. Deploy Manual

#### Passo 1: Build do Projeto
```bash
npm run build
```

#### Passo 2: Upload para VPS
```bash
# Usando SCP
scp -r dist/* root@38.135.26.143:/var/www/scoot-shop-spark/

# Usando rsync
rsync -avz dist/ root@38.135.26.143:/var/www/scoot-shop-spark/
```

#### Passo 3: Configurar Nginx
```bash
# Conectar na VPS
ssh root@38.135.26.143

# Criar configuração do Nginx
cat > /etc/nginx/sites-available/scoot-shop-spark << 'EOF'
server {
    listen 80;
    server_name 38.135.26.143;
    root /var/www/scoot-shop-spark;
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

# Ativar o site
ln -sf /etc/nginx/sites-available/scoot-shop-spark /etc/nginx/sites-enabled/

# Testar configuração
nginx -t

# Recarregar Nginx
systemctl reload nginx
```

## 🔧 Pré-requisitos

### Para Deploy Simples:
- Node.js instalado
- Nginx instalado na VPS
- Acesso SSH à VPS

### Para Deploy com Docker:
- Docker instalado localmente
- Docker instalado na VPS
- Acesso SSH à VPS

## 📱 Verificação do Deploy

Após o deploy, acesse:
- **URL**: http://38.135.26.143
- **Status do Nginx**: `ssh root@38.135.26.143 'systemctl status nginx'`
- **Status do Docker**: `ssh root@38.135.26.143 'docker ps'` (se usando Docker)

## 🚨 Solução de Problemas

### Erro de Permissão SSH:
```bash
# Adicionar chave SSH conhecida
ssh-keyscan -H 38.135.26.143 >> ~/.ssh/known_hosts
```

### Erro de Política de Execução (Windows):
```powershell
# Executar como administrador
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Nginx não está rodando:
```bash
# Verificar status
systemctl status nginx

# Iniciar se necessário
systemctl start nginx

# Habilitar para iniciar automaticamente
systemctl enable nginx
```

## 📊 Monitoramento

### Logs do Nginx:
```bash
tail -f /var/log/nginx/access.log
tail -f /var/log/nginx/error.log
```

### Logs do Docker:
```bash
docker logs scoot-shop-container
```

## 🔄 Atualizações

Para atualizar o site:
1. Execute o script de deploy novamente
2. Os arquivos serão substituídos automaticamente
3. O Nginx será recarregado

## 📞 Suporte

Em caso de problemas:
1. Verifique os logs do Nginx
2. Confirme se o build foi bem-sucedido
3. Verifique se a VPS está acessível
4. Teste a conectividade SSH








