#!/bin/bash

# Script de deploy para King Deportes Scraper en Netlify
# Ejecutar: chmod +x deploy.sh && ./deploy.sh

echo "🏆 King Deportes Scraper - Deploy Script"
echo "========================================"

# Verificar que estamos en el directorio correcto
if [ ! -f "package.json" ]; then
    echo "❌ Error: No se encontró package.json. Ejecuta desde el directorio raíz del proyecto."
    exit 1
fi

# Instalar dependencias
echo "📦 Instalando dependencias..."
npm install

# Verificar que la instalación fue exitosa
if [ $? -ne 0 ]; then
    echo "❌ Error: Falló la instalación de dependencias"
    exit 1
fi

# Ejecutar linting
echo "🔍 Ejecutando linting..."
npm run lint

# Construir el proyecto
echo "🔨 Construyendo proyecto para producción..."
npm run build

# Verificar que la construcción fue exitosa
if [ $? -ne 0 ]; then
    echo "❌ Error: Falló la construcción del proyecto"
    exit 1
fi

# Verificar que se creó el directorio dist
if [ ! -d "dist" ]; then
    echo "❌ Error: No se creó el directorio dist"
    exit 1
fi

echo "✅ Proyecto construido exitosamente"
echo "📁 Archivos generados en: ./dist"
echo ""
echo "🚀 Para deployar en Netlify:"
echo "1. Conecta tu repositorio a Netlify"
echo "2. Configura las variables de entorno (opcional)"
echo "3. Netlify detectará automáticamente la configuración"
echo ""
echo "📱 La aplicación estará disponible en:"
echo "- PC: Abre F12 → Console"
echo "- Móvil: Sigue las instrucciones en la app"
echo ""
echo "🎯 Características incluidas:"
echo "- Scraping en tiempo real"
echo "- Predicciones con IA"
echo "- Actualización automática"
echo "- Diseño responsive"
echo "- Múltiples vistas de datos"
echo ""
echo "📚 Documentación disponible en:"
echo "- README.md: Guía general"
echo "- PREDICCIONES.md: Guía de predicciones"
echo "- netlify.toml: Configuración de deploy"
echo ""
echo "✨ ¡Deploy completado! Tu aplicación está lista para Netlify."
