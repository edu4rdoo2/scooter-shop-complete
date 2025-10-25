# 🚀 Movendo projeto Scooter Shop para VPS Ubuntu 22
Write-Host "╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                    🚀 MOVENDO PROJETO 🚀                    ║" -ForegroundColor Cyan
Write-Host "║                                                              ║" -ForegroundColor Cyan
Write-Host "║  Transferindo Scooter Shop para VPS Ubuntu 22               ║" -ForegroundColor Cyan
Write-Host "║  VPS: 38.135.26.143                                         ║" -ForegroundColor Cyan
Write-Host "║                                                              ║" -ForegroundColor Cyan
Write-Host "║  ⚠️  Digite a senha quando solicitado: octKRibY              ║" -ForegroundColor Yellow
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Host "📦 Criando diretório na VPS..." -ForegroundColor Green
ssh vps-ubuntu "mkdir -p /var/www/scoot-shop-spark"

Write-Host "📁 Transferindo arquivos do projeto..." -ForegroundColor Green
$files = @(
    "package.json",
    "src/",
    "public/",
    "index.html",
    "vite.config.ts",
    "tailwind.config.ts",
    "tsconfig.json",
    "tsconfig.app.json",
    "tsconfig.node.json",
    "components.json",
    "postcss.config.js",
    "eslint.config.js"
)

foreach ($file in $files) {
    Write-Host "   - $file" -ForegroundColor Yellow
    scp -r $file vps-ubuntu:/var/www/scoot-shop-spark/
}

Write-Host "✅ Arquivos transferidos com sucesso!" -ForegroundColor Green
Write-Host ""
Write-Host "🔧 Configurando ambiente na VPS..." -ForegroundColor Green
ssh vps-ubuntu "cd /var/www/scoot-shop-spark && apt update && curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && apt-get install -y nodejs && npm install"

Write-Host "🚀 Projeto movido com sucesso!" -ForegroundColor Green
Write-Host ""
Write-Host "📍 Para acessar o projeto na VPS:" -ForegroundColor Cyan
Write-Host "   ssh vps-ubuntu" -ForegroundColor White
Write-Host "   cd /var/www/scoot-shop-spark" -ForegroundColor White
Write-Host "   npm run dev" -ForegroundColor White
Write-Host ""
