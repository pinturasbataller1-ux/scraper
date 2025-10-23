# King Deportes Scraper - README

## 🏆 Descripción

King Deportes Scraper es una aplicación web de scraping en tiempo real que obtiene datos deportivos de APIs públicas y genera predicciones inteligentes usando algoritmos de machine learning.

## ✨ Características

- **Scraping en Tiempo Real**: Actualización automática cada 10-300 segundos
- **Predicciones IA**: Algoritmo de Poisson modificado para análisis estadístico
- **Múltiples Deportes**: Fútbol, Baloncesto, Tenis, y más
- **Vistas Organizadas**: Por deporte, país, en vivo, y análisis de predicciones
- **Responsive Design**: Optimizado para móvil y desktop
- **Consola Interactiva**: Visualización detallada en consola del navegador

## 🚀 Instalación y Uso

### Desarrollo Local

```bash
# Instalar dependencias
npm install

# Ejecutar en modo desarrollo
npm run dev

# Construir para producción
npm run build
```

### Deploy en Netlify

1. Conecta tu repositorio a Netlify
2. Configura las variables de entorno (opcional):
   - `FOOTBALL_API_KEY`: API key para datos de fútbol
   - `BASKETBALL_API_KEY`: API key para datos de baloncesto
3. Netlify detectará automáticamente la configuración del `netlify.toml`

## 📱 Cómo Ver en Móvil

### Chrome (Android)
1. Abre el menú (3 puntos)
2. Ve a "Más herramientas"
3. Selecciona "Herramientas de desarrollador"
4. Ve a la pestaña "Console"

### Safari (iOS)
1. Ve a Configuración → Safari
2. Activa "Avanzado"
3. Activa "Inspector web"
4. En Safari, ve a Desarrollo → [Tu dispositivo]

### Firefox (Android)
1. Abre el menú
2. Ve a "Herramientas"
3. Selecciona "Herramientas de desarrollador"
4. Ve a la pestaña "Console"

### Alternativa
Usa la vista de escritorio en tu móvil para mejor experiencia.

## 🧠 Sistema de Predicciones

### Algoritmo Utilizado
- **Modelo**: Distribución de Poisson modificada
- **Factores**: Rendimiento histórico, forma reciente, factor local/visitante
- **Confianza**: Calculada basada en la consistencia de los datos

### Cómo Funciona
1. **Análisis Estadístico**: Evalúa el rendimiento histórico de cada equipo
2. **Factor de Forma**: Considera los últimos resultados y tendencias
3. **Ventaja Local**: Ajusta probabilidades según el factor campo
4. **Normalización**: Asegura que las probabilidades sumen 100%

### Interpretación de Resultados
- **Probabilidad Local**: % de victoria del equipo local
- **Probabilidad Empate**: % de empate (solo fútbol)
- **Probabilidad Visitante**: % de victoria del equipo visitante
- **Confianza**: Nivel de certeza del modelo (60-95%)

## 🔧 Configuración de APIs

### APIs Recomendadas
- **Fútbol**: API-Sports.io, Football-Data.org
- **Baloncesto**: API-Sports.io, NBA API
- **Tenis**: ATP/WTA APIs

### Variables de Entorno
```env
FOOTBALL_API_KEY=tu_api_key_aqui
BASKETBALL_API_KEY=tu_api_key_aqui
```

## 📊 Estructura del Proyecto

```
src/
├── components/
│   └── ConsolaScraper.tsx    # Componente principal
├── services/
│   └── scraperService.ts      # Lógica de scraping y predicciones
├── types/
│   └── scraper.ts            # Definiciones de tipos
└── App.tsx                   # Punto de entrada
```

## 🎯 Uso de Predicciones

### Para Apuestas Deportivas
1. **Análisis**: Usa las probabilidades como referencia
2. **Valor**: Compara con cuotas de casas de apuestas
3. **Gestión**: Nunca apuestes más del 2-5% de tu bankroll
4. **Responsabilidad**: Las predicciones son informativas, no garantías

### Para Análisis Deportivo
1. **Tendencias**: Identifica patrones en los datos
2. **Comparación**: Analiza diferentes ligas y países
3. **Tiempo Real**: Monitorea cambios durante partidos en vivo
4. **Histórico**: Usa datos pasados para validar predicciones

## ⚠️ Limitaciones y Consideraciones

- **Datos Simulados**: En modo demo, los datos son simulados pero realistas
- **APIs Reales**: Para producción, configura APIs reales
- **Límites de Rate**: Respeta los límites de las APIs utilizadas
- **Precisión**: Las predicciones son estimaciones, no certezas absolutas

## 🔄 Actualización Automática

- **Intervalo**: Configurable entre 10 segundos y 5 minutos
- **Modo Silencioso**: Actualizaciones automáticas sin interrumpir la UI
- **Indicadores**: Estado de conexión y contador de actualizaciones
- **Manejo de Errores**: Reconexión automática en caso de fallos

## 📈 Métricas Disponibles

- Total de pronósticos activos
- Partidos en vivo
- Predicciones generadas por IA
- Tiempo de última actualización
- Contador de actualizaciones realizadas

## 🛠️ Tecnologías Utilizadas

- **Frontend**: React + TypeScript + Vite
- **Styling**: Tailwind CSS
- **Icons**: Lucide React
- **Deploy**: Netlify
- **APIs**: REST APIs deportivas

## 📝 Licencia

Este proyecto es para fines educativos y de demostración. Respeta los términos de uso de las APIs utilizadas.

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:
1. Fork el proyecto
2. Crea una rama para tu feature
3. Commit tus cambios
4. Push a la rama
5. Abre un Pull Request

## 📞 Soporte

Para soporte técnico o preguntas sobre el uso de predicciones, contacta al desarrollador.

---

**⚠️ Disclaimer**: Esta aplicación es para fines informativos y educativos. Las predicciones deportivas no garantizan resultados. Usa responsablemente cualquier información para análisis o apuestas deportivas.
