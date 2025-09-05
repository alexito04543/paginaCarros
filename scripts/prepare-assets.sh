#!/bin/bash

# Script para preparar assets pesados para repositorio separado

echo "🚀 Preparando assets para deploy en Cloudflare Pages..."

# Crear directorio para assets pesados
ASSETS_DIR="../sports-car-models"
mkdir -p "$ASSETS_DIR"

echo "📁 Creando estructura de directorios..."
mkdir -p "$ASSETS_DIR/models"
mkdir -p "$ASSETS_DIR/images/carro3"

echo "📦 Copiando modelos 3D..."
if [ -f "public/models/2016_ferrari_488_gtb.glb" ]; then
    cp "public/models/2016_ferrari_488_gtb.glb" "$ASSETS_DIR/models/"
    echo "✅ Ferrari copiado ($(du -h public/models/2016_ferrari_488_gtb.glb | cut -f1))"
fi

if [ -f "public/models/lamborghini_huracan_evo.glb" ]; then
    cp "public/models/lamborghini_huracan_evo.glb" "$ASSETS_DIR/models/"
    echo "✅ Lamborghini copiado ($(du -h public/models/lamborghini_huracan_evo.glb | cut -f1))"
fi

if [ -f "public/models/mclaren_720s.glb" ]; then
    cp "public/models/mclaren_720s.glb" "$ASSETS_DIR/models/"
    echo "✅ McLaren copiado ($(du -h public/models/mclaren_720s.glb | cut -f1))"
fi

echo "🎞️  Copiando frames de animación..."
if [ -d "public/images/carro3" ]; then
    cp -r public/images/carro3/* "$ASSETS_DIR/images/carro3/"
    FRAME_COUNT=$(ls public/images/carro3/*.jpg 2>/dev/null | wc -l)
    echo "✅ $FRAME_COUNT frames copiados"
fi

echo "📊 Tamaño total de assets:"
du -sh "$ASSETS_DIR"

# Crear README para el repositorio de assets
cat > "$ASSETS_DIR/README.md" << 'EOF'
# Sports Car Models - Assets Repository

Este repositorio contiene los modelos 3D y assets pesados para la aplicación Sports Car Showcase.

## Contenido

- `/models/` - Modelos 3D en formato GLB
- `/images/carro3/` - Frames para animaciones

## Uso

Los assets son cargados dinámicamente desde:
```
https://raw.githubusercontent.com/YOUR_USERNAME/sports-car-models/main/
```

## Tamaños

- Ferrari 488 GTB: ~10MB
- Lamborghini Huracán EVO: ~29MB  
- McLaren 720S: ~57MB
- Frames animación: ~4.5MB (67 imágenes)

Total: ~100MB
EOF

# Crear .gitattributes para LFS (Large File Storage)
cat > "$ASSETS_DIR/.gitattributes" << 'EOF'
*.glb filter=lfs diff=lfs merge=lfs -text
*.jpg filter=lfs diff=lfs merge=lfs -text
*.png filter=lfs diff=lfs merge=lfs -text
*.gif filter=lfs diff=lfs merge=lfs -text
EOF

echo "📝 Creados archivos de configuración"
echo ""
echo "🎯 SIGUIENTE PASO:"
echo "1. cd $ASSETS_DIR"
echo "2. git init"
echo "3. git lfs install"
echo "4. git add ."
echo "5. git commit -m 'Add 3D models and assets'"
echo "6. git remote add origin https://github.com/TU_USUARIO/sports-car-models.git"
echo "7. git push -u origin main"
echo ""
echo "✅ Assets preparados en: $ASSETS_DIR"