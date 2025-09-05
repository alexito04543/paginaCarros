# 🚀 Script de PowerShell para deploy en Cloudflare Pages
# Ejecutar paso a paso copiando y pegando cada bloque

Write-Host "🚀 CLOUDFLARE PAGES DEPLOYMENT - PASO A PASO" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "PASO 1: NAVEGAR AL PROYECTO" -ForegroundColor Yellow
Write-Host "Copia y pega este comando:" -ForegroundColor Green
Write-Host 'Set-Location "C:\xampp\htdocs\web13DCarros\sports-car-showcase"' -ForegroundColor White
Write-Host ""

Write-Host "PASO 2: CREAR DIRECTORIO PARA ASSETS PESADOS" -ForegroundColor Yellow  
Write-Host "Copia y pega estos comandos uno por uno:" -ForegroundColor Green
Write-Host 'New-Item -ItemType Directory -Path "..\sports-car-models" -Force' -ForegroundColor White
Write-Host 'New-Item -ItemType Directory -Path "..\sports-car-models\models" -Force' -ForegroundColor White
Write-Host 'New-Item -ItemType Directory -Path "..\sports-car-models\images" -Force' -ForegroundColor White
Write-Host 'New-Item -ItemType Directory -Path "..\sports-car-models\images\carro3" -Force' -ForegroundColor White
Write-Host ""

Write-Host "PASO 3: COPIAR MODELOS 3D PESADOS" -ForegroundColor Yellow
Write-Host "Copia y pega estos comandos:" -ForegroundColor Green
Write-Host 'Copy-Item "public\models\*.glb" -Destination "..\sports-car-models\models\" -Force' -ForegroundColor White
Write-Host 'Copy-Item "public\images\carro3\*" -Destination "..\sports-car-models\images\carro3\" -Recurse -Force' -ForegroundColor White
Write-Host ""

Write-Host "PASO 4: VERIFICAR TAMAÑOS" -ForegroundColor Yellow
Write-Host "Copia y pega este comando para ver los tamaños:" -ForegroundColor Green
Write-Host 'Get-ChildItem "..\sports-car-models" -Recurse | Measure-Object -Property Length -Sum | ForEach-Object {[math]::Round($_.Sum / 1MB, 2).ToString() + " MB total"}' -ForegroundColor White
Write-Host ""

Write-Host "PASO 5: INSTALAR CLOUDFLARE CLI" -ForegroundColor Yellow
Write-Host "Copia y pega este comando:" -ForegroundColor Green
Write-Host 'npm install -g wrangler' -ForegroundColor White
Write-Host ""

Write-Host "PASO 6: LOGIN EN CLOUDFLARE (abrirá navegador)" -ForegroundColor Yellow
Write-Host "Copia y pega este comando:" -ForegroundColor Green
Write-Host 'wrangler login' -ForegroundColor White
Write-Host ""

Write-Host "PASO 7: BUILD PARA PRODUCCIÓN" -ForegroundColor Yellow
Write-Host "Copia y pega este comando:" -ForegroundColor Green
Write-Host 'npm run build' -ForegroundColor White
Write-Host ""

Write-Host "PASO 8: DEPLOY A CLOUDFLARE PAGES" -ForegroundColor Yellow
Write-Host "Copia y pega este comando:" -ForegroundColor Green
Write-Host 'wrangler pages deploy out\ --project-name=sports-car-showcase' -ForegroundColor White
Write-Host ""

Write-Host "PASO 9: CONFIGURAR REPOSITORIO DE ASSETS" -ForegroundColor Yellow
Write-Host "Navegar al directorio de assets:" -ForegroundColor Green
Write-Host 'Set-Location "..\sports-car-models"' -ForegroundColor White
Write-Host ""
Write-Host "Inicializar Git:" -ForegroundColor Green
Write-Host 'git init' -ForegroundColor White
Write-Host 'git add .' -ForegroundColor White
Write-Host 'git commit -m "Add 3D models and assets"' -ForegroundColor White
Write-Host ""

Write-Host "⚠️  IMPORTANTE: Antes del paso 10, ve a GitHub y crea estos repositorios:" -ForegroundColor Red
Write-Host "1. sports-car-showcase (código principal)" -ForegroundColor White
Write-Host "2. sports-car-models (assets pesados)" -ForegroundColor White
Write-Host ""

Write-Host "PASO 10: SUBIR A GITHUB (reemplaza TU_USUARIO)" -ForegroundColor Yellow
Write-Host "Para repositorio de assets:" -ForegroundColor Green
Write-Host 'git remote add origin https://github.com/TU_USUARIO/sports-car-models.git' -ForegroundColor White
Write-Host 'git branch -M main' -ForegroundColor White
Write-Host 'git push -u origin main' -ForegroundColor White
Write-Host ""

Write-Host "Para repositorio principal:" -ForegroundColor Green
Write-Host 'Set-Location "..\sports-car-showcase"' -ForegroundColor White
Write-Host 'git add .' -ForegroundColor White
Write-Host 'git commit -m "Configure for Cloudflare Pages"' -ForegroundColor White
Write-Host 'git remote add origin https://github.com/TU_USUARIO/sports-car-showcase.git' -ForegroundColor White
Write-Host 'git branch -M main' -ForegroundColor White
Write-Host 'git push -u origin main' -ForegroundColor White
Write-Host ""

Write-Host "🎯 ACTUALIZACIÓN FINAL NECESARIA:" -ForegroundColor Magenta
Write-Host "En el archivo src\config\assets.ts cambia:" -ForegroundColor Green
Write-Host "MODELS_BASE_URL: 'https://raw.githubusercontent.com/TU_USUARIO/sports-car-models/main'" -ForegroundColor White
Write-Host ""

Write-Host "✅ RESULTADO: Tu sitio estará en https://sports-car-showcase.pages.dev" -ForegroundColor Green
Write-Host "🎉 COSTO TOTAL: $0.00 - Completamente GRATIS" -ForegroundColor Green