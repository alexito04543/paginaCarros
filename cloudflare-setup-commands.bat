@echo off
echo 🚀 CONFIGURACION CLOUDFLARE PAGES - COMANDOS PASO A PASO
echo.

echo PASO 1: INSTALAR WRANGLER CLI (Cloudflare)
echo npm install -g wrangler
echo.

echo PASO 2: LOGIN EN CLOUDFLARE
echo wrangler login
echo.

echo PASO 3: CREAR PROYECTO EN CLOUDFLARE PAGES
echo wrangler pages project create sports-car-showcase
echo.

echo PASO 4: BUILD DEL PROYECTO
echo npm run build
echo.

echo PASO 5: DEPLOY INICIAL
echo wrangler pages deploy out/ --project-name=sports-car-showcase
echo.

echo PASO 6: CONFIGURAR DOMINIO PERSONALIZADO (OPCIONAL)
echo wrangler pages domain add sports-car-showcase tu-dominio.com
echo.

echo ✅ COMANDOS PREPARADOS
echo Ejecuta cada comando uno por uno en orden
echo.
pause