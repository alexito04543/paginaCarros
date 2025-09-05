# 🚀 Setup Cloudflare Pages - Guía Completa

## PASO 1: Crear cuenta en GitHub y Cloudflare (GRATIS)

### GitHub:
1. Ve a [github.com](https://github.com) y crea cuenta gratis
2. Crea un repositorio público: `sports-car-showcase`
3. Crea otro repositorio público: `sports-car-models`

### Cloudflare:
1. Ve a [dash.cloudflare.com](https://dash.cloudflare.com/sign-up) 
2. Crea cuenta gratuita
3. Ve a "Pages" en el dashboard

## PASO 2: Preparar assets pesados

```bash
# 1. Navegar a tu directorio del proyecto
cd /c/xampp/htdocs/web13DCarros/sports-car-showcase

# 2. Crear directorio temporal para assets
mkdir ../sports-car-models
cd ../sports-car-models

# 3. Inicializar Git
git init
git remote add origin https://github.com/TU_USUARIO/sports-car-models.git

# 4. Copiar modelos pesados
mkdir models images
cp ../sports-car-showcase/public/models/*.glb ./models/
cp -r ../sports-car-showcase/public/images/carro3 ./images/

# 5. Subir a GitHub
git add .
git commit -m "Add 3D models and animation frames"
git push -u origin main
```

## PASO 3: Actualizar configuración

### En `src/config/assets.ts`, reemplazar:
```typescript
MODELS_BASE_URL: 'https://raw.githubusercontent.com/TU_USUARIO/sports-car-models/main',
```

## PASO 4: Build y Deploy

```bash
# Regresar a tu proyecto
cd ../sports-car-showcase

# Build para producción
npm run build

# Si todo sale bien, subir a GitHub
git add .
git commit -m "Configure for Cloudflare Pages deployment"
git push
```

## PASO 5: Conectar Cloudflare Pages

1. En Cloudflare Pages, click "Create a project"
2. Conectar tu repositorio `sports-car-showcase`
3. Configuración:
   - **Build command**: `npm run build`
   - **Output directory**: `out`
   - **Node version**: `18`

## PASO 6: Variables de entorno (opcional)

En Cloudflare Pages > Settings > Environment variables:
```
NODE_ENV = production
NEXT_PUBLIC_ASSETS_CDN = https://raw.githubusercontent.com/TU_USUARIO/sports-car-models/main
```

## ✅ RESULTADO

Tu sitio estará disponible en: `https://sports-car-showcase.pages.dev`

### Ventajas conseguidas:
- ✅ Hosting gratuito e ilimitado
- ✅ CDN mundial (200+ ubicaciones)
- ✅ Bandwidth ilimitado
- ✅ HTTPS automático
- ✅ Deploys automáticos desde Git

### Costo total: **$0.00** 💰