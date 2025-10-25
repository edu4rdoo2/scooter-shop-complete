# 🚀 Scooter Shop - Como Usar

## 📋 **Inicialização Automática**

### **Opção 1: Script Automático (Recomendado)**
```bash
# Duplo clique no arquivo:
auto-start.bat
```

### **Opção 2: Script Simples**
```bash
# Duplo clique no arquivo:
start-project.bat
```

### **Opção 3: PowerShell**
```powershell
# Duplo clique no arquivo:
start-project.ps1
```

### **Opção 4: Comando NPM**
```bash
npm run auto-start
```

## 🌐 **Acesso ao Site**

Após executar qualquer um dos scripts acima:
- **URL Local:** http://localhost:8080
- **URL Rede:** http://[SEU_IP]:8080

## ⚙️ **Configurações**

### **Porta do Servidor:** 8080
### **Host:** 0.0.0.0 (acessível de qualquer lugar)
### **Modo:** Desenvolvimento (hot reload ativo)

## 🛠️ **Comandos Úteis**

```bash
# Iniciar desenvolvimento
npm run dev

# Iniciar com host específico
npm run start

# Build para produção
npm run build

# Preview da build
npm run preview

# Lint do código
npm run lint
```

## 🔧 **Troubleshooting**

### **Problema: Porta 8080 ocupada**
```bash
# Verificar processos na porta
netstat -an | findstr :8080

# Matar processo se necessário
taskkill /f /im node.exe
```

### **Problema: Node.js não encontrado**
- Instale o Node.js: https://nodejs.org/
- Reinicie o terminal após instalação

### **Problema: Dependências não instaladas**
```bash
npm install
```

## 📱 **Acesso Mobile**

Para acessar de outros dispositivos na mesma rede:
1. Descubra seu IP local: `ipconfig`
2. Acesse: `http://[SEU_IP]:8080`

## 🚀 **Deploy para VPS**

Para fazer deploy na VPS (38.135.26.143):
```bash
# Deploy automático
.\deploy.ps1

# Ou deploy rápido
quick-deploy.bat
```

---
**🎯 Agora é só executar qualquer um dos scripts e o projeto vai abrir automaticamente no seu navegador!**







