# 🚀 Setup rápido automatizado para Cloudflare Pages
param(
    [string]$GitHubUsername = "TU_USUARIO"
)

Write-Host "🚀 INICIANDO SETUP AUTOMATIZADO..." -ForegroundColor Cyan

# Verificar si estamos en el directorio correcto
if (!(Test-Path "package.json")) {
    Write-Host "❌ ERROR: Ejecuta este script desde el directorio del proyecto" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Directorio correcto detectado" -ForegroundColor Green

# Paso 1: Crear estructura para assets
Write-Host "`n📁 Creando estructura para assets pesados..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path "..\sports-car-models" -Force | Out-Null
New-Item -ItemType Directory -Path "..\sports-car-models\models" -Force | Out-Null
New-Item -ItemType Directory -Path "..\sports-car-models\images" -Force | Out-Null
New-Item -ItemType Directory -Path "..\sports-car-models\images\carro3" -Force | Out-Null

# Paso 2: Copiar assets pesados
Write-Host "📦 Copiando modelos 3D y assets..." -ForegroundColor Yellow
try {
    Copy-Item "public\models\*.glb" -Destination "..\sports-car-models\models\" -Force
    Copy-Item "public\images\carro3\*" -Destination "..\sports-car-models\images\carro3\" -Recurse -Force
    Write-Host "✅ Assets copiados correctamente" -ForegroundColor Green
} catch {
    Write-Host "⚠️ Algunos assets no se pudieron copiar (esto es normal si no existen)" -ForegroundColor Yellow
}

# Paso 3: Calcular tamaño total
$totalSize = (Get-ChildItem "..\sports-car-models" -Recurse -File | Measure-Object -Property Length -Sum).Sum
$sizeMB = [math]::Round($totalSize / 1MB, 2)
Write-Host "📊 Tamaño total de assets: $sizeMB MB" -ForegroundColor Cyan

# Paso 4: Crear README para assets
$readmeContent = @"
# Sports Car Models - Assets Repository

Este repositorio contiene los modelos 3D y assets pesados para la aplicación Sports Car Showcase.

## Contenido

- `/models/` - Modelos 3D en formato GLB
- `/images/carro3/` - Frames para animaciones (67 imágenes)

## Uso

Los assets son cargados dinámicamente desde:
``````
https://raw.githubusercontent.com/$GitHubUsername/sports-car-models/main/
``````

## Tamaños Aproximados

- Ferrari 488 GTB: ~10MB
- Lamborghini Huracán EVO: ~29MB  
- McLaren 720S: ~57MB
- Frames animación: ~4.5MB (67 imágenes)

**Total: ~$sizeMB MB**

## Deployment

Este repositorio debe estar público en GitHub para funcionar con Cloudflare Pages.
"@

$readmeContent | Out-File -FilePath "..\sports-car-models\README.md" -Encoding UTF8

# Paso 5: Crear .gitignore para assets
$gitignoreContent = @"
# OS generated files
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
ehthumbs.db
Thumbs.db

# Backup files
*.bak
*.tmp
"@

$gitignoreContent | Out-File -FilePath "..\sports-car-models\.gitignore" -Encoding UTF8

Write-Host "✅ Archivos de configuración creados" -ForegroundColor Green

# Paso 6: Mostrar siguientes pasos
Write-Host "`n🎯 SIGUIENTES PASOS MANUALES:" -ForegroundColor Magenta
Write-Host "1. Ve a GitHub y crea estos repositorios PÚBLICOS:" -ForegroundColor White
Write-Host "   - sports-car-showcase" -ForegroundColor Cyan
Write-Host "   - sports-car-models" -ForegroundColor Cyan
Write-Host ""
Write-Host "2. Actualiza el archivo src\config\assets.ts:" -ForegroundColor White
Write-Host "   Cambia TU_USUARIO por tu username real de GitHub" -ForegroundColor Cyan
Write-Host ""
Write-Host "3. Ejecuta estos comandos para subir assets:" -ForegroundColor White
Write-Host "   cd ..\sports-car-models" -ForegroundColor Gray
Write-Host "   git init" -ForegroundColor Gray
Write-Host "   git add ." -ForegroundColor Gray
Write-Host "   git commit -m `"Add 3D models and assets`"" -ForegroundColor Gray
Write-Host "   git remote add origin https://github.com/$GitHubUsername/sports-car-models.git" -ForegroundColor Gray
Write-Host "   git branch -M main" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Para el proyecto principal:" -ForegroundColor White
Write-Host "   git add ." -ForegroundColor Gray
Write-Host "   git commit -m `"Configure for Cloudflare Pages`"" -ForegroundColor Gray
Write-Host "   git remote add origin https://github.com/$GitHubUsername/sports-car-showcase.git" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "5. Deploy a Cloudflare:" -ForegroundColor White
Write-Host "   npm install -g wrangler" -ForegroundColor Gray
Write-Host "   wrangler login" -ForegroundColor Gray
Write-Host "   npm run build" -ForegroundColor Gray
Write-Host "   wrangler pages deploy out\ --project-name=sports-car-showcase" -ForegroundColor Gray
Write-Host ""
Write-Host "🌟 Tu sitio estará disponible en: https://sports-car-showcase.pages.dev" -ForegroundColor Green
Write-Host "💰 Costo total: $0.00 - Completamente GRATIS!" -ForegroundColor Green

Write-Host "`n✅ Setup completado! Sigue los pasos manuales arriba." -ForegroundColor Green