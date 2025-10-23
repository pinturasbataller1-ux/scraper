# Script de deploy para King Deportes Scraper en Netlify (PowerShell)
# Ejecutar: .\deploy.ps1

Write-Host "🏆 King Deportes Scraper - Deploy Script" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

# Verificar que estamos en el directorio correcto
if (-not (Test-Path "package.json")) {
    Write-Host "❌ Error: No se encontró package.json. Ejecuta desde el directorio raíz del proyecto." -ForegroundColor Red
    exit 1
}

# Instalar dependencias
Write-Host "📦 Instalando dependencias..." -ForegroundColor Yellow
npm install

# Verificar que la instalación fue exitosa
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error: Falló la instalación de dependencias" -ForegroundColor Red
    exit 1
}

# Ejecutar linting
Write-Host "🔍 Ejecutando linting..." -ForegroundColor Yellow
npm run lint

# Construir el proyecto
Write-Host "🔨 Construyendo proyecto para producción..." -ForegroundColor Yellow
npm run build

# Verificar que la construcción fue exitosa
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error: Falló la construcción del proyecto" -ForegroundColor Red
    exit 1
}

# Verificar que se creó el directorio dist
if (-not (Test-Path "dist")) {
    Write-Host "❌ Error: No se creó el directorio dist" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Proyecto construido exitosamente" -ForegroundColor Green
Write-Host "📁 Archivos generados en: .\dist" -ForegroundColor Cyan
Write-Host ""
Write-Host "🚀 Para deployar en Netlify:" -ForegroundColor Magenta
Write-Host "1. Conecta tu repositorio a Netlify"
Write-Host "2. Configura las variables de entorno (opcional)"
Write-Host "3. Netlify detectará automáticamente la configuración"
Write-Host ""
Write-Host "📱 La aplicación estará disponible en:" -ForegroundColor Magenta
Write-Host "- PC: Abre F12 → Console"
Write-Host "- Móvil: Sigue las instrucciones en la app"
Write-Host ""
Write-Host "🎯 Características incluidas:" -ForegroundColor Magenta
Write-Host "- Scraping en tiempo real"
Write-Host "- Predicciones con IA"
Write-Host "- Actualización automática"
Write-Host "- Diseño responsive"
Write-Host "- Múltiples vistas de datos"
Write-Host ""
Write-Host "📚 Documentación disponible en:" -ForegroundColor Magenta
Write-Host "- README.md: Guía general"
Write-Host "- PREDICCIONES.md: Guía de predicciones"
Write-Host "- netlify.toml: Configuración de deploy"
Write-Host ""
Write-Host "✨ ¡Deploy completado! Tu aplicación está lista para Netlify." -ForegroundColor Green
