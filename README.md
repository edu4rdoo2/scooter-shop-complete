# 🚀 Scooter Shop - Loja de Patinetes Elétricos

![Scooter Shop](https://img.shields.io/badge/React-18.3.1-blue)
![Vite](https://img.shields.io/badge/Vite-5.4.19-646CFF)
![TypeScript](https://img.shields.io/badge/TypeScript-5.8.3-3178C6)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.4.17-38B2AC)

## 📋 **Sobre o Projeto**

Scooter Shop é uma loja online moderna e responsiva para patinetes elétricos, desenvolvida com React, TypeScript e Tailwind CSS. O projeto inclui funcionalidades completas de e-commerce com carrinho de compras, checkout, sistema de avaliações e deploy automático para VPS.

## ✨ **Funcionalidades**

- 🛒 **Carrinho de Compras** - Adicionar/remover produtos
- 💳 **Checkout Completo** - Processo de compra integrado
- ⭐ **Sistema de Avaliações** - Avaliações e comentários
- 📱 **Design Responsivo** - Funciona em todos os dispositivos
- 🚀 **Deploy Automático** - Scripts para VPS Ubuntu 22
- 🐳 **Docker Support** - Containerização completa
- 🌐 **Nginx Config** - Configuração otimizada

## 🛠️ **Tecnologias Utilizadas**

- **Frontend:** React 18.3.1, TypeScript 5.8.3
- **Build Tool:** Vite 5.4.19
- **Styling:** Tailwind CSS 3.4.17
- **UI Components:** Radix UI, Shadcn/ui
- **Icons:** Lucide React
- **Forms:** React Hook Form + Zod
- **State Management:** React Query
- **Deploy:** Docker, Nginx, Ubuntu 22

## 🚀 **Como Executar**

### **Desenvolvimento Local**

```bash
# Instalar dependências
npm install

# Executar em desenvolvimento
npm run dev

# Build para produção
npm run build

# Preview da build
npm run preview
```

### **Scripts Automáticos**

```bash
# Windows - Inicialização automática
auto-start.bat

# PowerShell - Inicialização automática
start-project.ps1

# NPM - Inicialização automática
npm run auto-start
```

## 🌐 **Deploy para VPS**

### **Deploy Automático**

```bash
# Deploy completo para VPS
complete-move-to-vps.bat

# Deploy com Docker
deploy-docker.sh

# Deploy rápido
quick-deploy.bat
```

### **Configuração Manual**

```bash
# 1. Conectar na VPS
ssh root@38.135.26.143

# 2. Configurar ambiente
chmod +x setup-vps.sh
./setup-vps.sh

# 3. Acessar o site
http://38.135.26.143
```

## 📁 **Estrutura do Projeto**

```
scooter-shop/
├── src/
│   ├── components/          # Componentes React
│   ├── pages/              # Páginas da aplicação
│   ├── assets/             # Imagens e recursos
│   └── lib/                # Utilitários
├── public/                 # Arquivos estáticos
├── scripts/                # Scripts de deploy
├── Dockerfile              # Configuração Docker
├── nginx.conf              # Configuração Nginx
└── README.md               # Este arquivo
```

## 🔧 **Scripts Disponíveis**

- `npm run dev` - Servidor de desenvolvimento
- `npm run build` - Build para produção
- `npm run preview` - Preview da build
- `npm run lint` - Lint do código
- `npm run auto-start` - Inicialização automática

## 🐳 **Docker**

```bash
# Build da imagem
docker build -t scooter-shop .

# Executar container
docker run -p 80:80 scooter-shop
```

## 🌐 **Acesso**

- **Local:** http://localhost:8080
- **VPS:** http://38.135.26.143
- **Desenvolvimento:** http://localhost:8080

## 📱 **Responsividade**

O projeto é totalmente responsivo e funciona em:
- 📱 **Mobile** (320px+)
- 📱 **Tablet** (768px+)
- 💻 **Desktop** (1024px+)
- 🖥️ **Large Desktop** (1440px+)

## 🚀 **Deploy Automático**

O projeto inclui scripts completos para deploy automático em VPS Ubuntu 22:

- **Bash Scripts** - Para Linux/Mac
- **PowerShell Scripts** - Para Windows
- **Batch Scripts** - Para Windows CMD
- **Docker Support** - Containerização
- **Nginx Config** - Servidor web otimizado

## 📞 **Suporte**

Para dúvidas ou problemas:
- 📧 **Email:** eduardo@example.com
- 🐛 **Issues:** GitHub Issues
- 📖 **Documentação:** COMO_USAR.md

## 📄 **Licença**

Este projeto está sob a licença MIT. Veja o arquivo LICENSE para mais detalhes.

---

**🎯 Desenvolvido com ❤️ por Eduardo**

**🚀 Scooter Shop - Sua loja de patinetes elétricos!**