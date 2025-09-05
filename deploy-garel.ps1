# 🚀 Deploy personalizado para Garel Flores
# Email: Garelflores@gmail.com

Write-Host "🎯 DEPLOY PARA GAREL FLORES - CLOUDFLARE PAGES" -ForegroundColor Cyan
Write-Host "Email: Garelflores@gmail.com" -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$GitHubUsername = "Garelflores"

Write-Host "✅ Tu configuración ya está actualizada para GitHub usuario: $GitHubUsername" -ForegroundColor Green
Write-Host ""

# Verificar directorio actual
if (!(Test-Path "package.json")) {
    Write-Host "❌ ERROR: Debes estar en el directorio del proyecto" -ForegroundColor Red
    Write-Host "Ejecuta: Set-Location `"C:\xampp\htdocs\web13DCarros\sports-car-showcase`"" -ForegroundColor Yellow
    exit 1
}

Write-Host "PASO 1: CREAR ESTRUCTURA PARA ASSETS" -ForegroundColor Yellow
Write-Host "Ejecuta estos comandos:" -ForegroundColor Green
Write-Host 'New-Item -ItemType Directory -Path "..\sports-car-models\models" -Force' -ForegroundColor White
Write-Host 'New-Item -ItemType Directory -Path "..\sports-car-models\images\carro3" -Force' -ForegroundColor White
Write-Host ""

Write-Host "PASO 2: COPIAR ASSETS PESADOS" -ForegroundColor Yellow
Write-Host "Ejecuta estos comandos:" -ForegroundColor Green  
Write-Host 'Copy-Item "public\models\*.glb" -Destination "..\sports-car-models\models\" -Force' -ForegroundColor White
Write-Host 'Copy-Item "public\images\carro3\*" -Destination "..\sports-car-models\images\carro3\" -Recurse -Force' -ForegroundColor White
Write-Host ""

Write-Host "PASO 3: INSTALAR CLOUDFLARE CLI (si no lo tienes)" -ForegroundColor Yellow
Write-Host "Ejecuta:" -ForegroundColor Green
Write-Host 'npm install -g wrangler' -ForegroundColor White
Write-Host ""

Write-Host "PASO 4: CONECTAR CON TU CUENTA CLOUDFLARE" -ForegroundColor Yellow
Write-Host "Ejecuta (abrirá navegador, usa tu cuenta Garelflores@gmail.com):" -ForegroundColor Green
Write-Host 'wrangler login' -ForegroundColor White
Write-Host ""

Write-Host "PASO 5: BUILD PARA PRODUCCIÓN" -ForegroundColor Yellow
Write-Host "Ejecuta:" -ForegroundColor Green
Write-Host 'npm run build' -ForegroundColor White
Write-Host ""

Write-Host "PASO 6: DEPLOY A CLOUDFLARE PAGES" -ForegroundColor Yellow
Write-Host "Ejecuta:" -ForegroundColor Green
Write-Host 'wrangler pages deploy out\ --project-name=sports-car-showcase' -ForegroundColor White
Write-Host ""

Write-Host "🔥 REPOSITORIOS QUE NECESITAS CREAR EN GITHUB:" -ForegroundColor Magenta
Write-Host "Ve a https://github.com/new y crea (PÚBLICOS):" -ForegroundColor White
Write-Host "1. Repositorio: sports-car-showcase" -ForegroundColor Cyan
Write-Host "2. Repositorio: sports-car-models" -ForegroundColor Cyan
Write-Host ""

Write-Host "PASO 7: SUBIR ASSETS A GITHUB" -ForegroundColor Yellow
Write-Host "Ejecuta en orden:" -ForegroundColor Green
Write-Host 'Set-Location "..\sports-car-models"' -ForegroundColor White
Write-Host 'git init' -ForegroundColor White
Write-Host 'git add .' -ForegroundColor White
Write-Host 'git commit -m "Add 3D models and assets"' -ForegroundColor White
Write-Host 'git remote add origin https://github.com/Garelflores/sports-car-models.git' -ForegroundColor White
Write-Host 'git branch -M main' -ForegroundColor White
Write-Host 'git push -u origin main' -ForegroundColor White
Write-Host ""

Write-Host "PASO 8: SUBIR PROYECTO PRINCIPAL" -ForegroundColor Yellow
Write-Host "Ejecuta:" -ForegroundColor Green
Write-Host 'Set-Location "..\sports-car-showcase"' -ForegroundColor White
Write-Host 'git add .' -ForegroundColor White
Write-Host 'git commit -m "Deploy to Cloudflare Pages - Garel Flores"' -ForegroundColor White
Write-Host 'git remote add origin https://github.com/Garelflores/sports-car-showcase.git' -ForegroundColor White
Write-Host 'git branch -M main' -ForegroundColor White
Write-Host 'git push -u origin main' -ForegroundColor White
Write-Host ""

Write-Host "🎉 RESULTADO FINAL:" -ForegroundColor Green
Write-Host "Tu sitio estará disponible en: https://sports-car-showcase.pages.dev" -ForegroundColor Cyan
Write-Host "💰 Costo: $0.00 - Completamente GRATIS para siempre!" -ForegroundColor Green
Write-Host ""

Write-Host "⚡ COMANDOS RÁPIDOS PARA COPIAR/PEGAR:" -ForegroundColor Magenta
Write-Host "# Setup inicial" -ForegroundColor Gray
Write-Host 'New-Item -ItemType Directory -Path "..\sports-car-models\models" -Force; Copy-Item "public\models\*.glb" -Destination "..\sports-car-models\models\" -Force' -ForegroundColor White
Write-Host ""
Write-Host "# Cloudflare deploy" -ForegroundColor Gray  
Write-Host 'npm install -g wrangler; wrangler login; npm run build; wrangler pages deploy out\ --project-name=sports-car-showcase' -ForegroundColor White