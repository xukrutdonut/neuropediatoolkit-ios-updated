#!/bin/bash

# NeuropediaToolkit iOS - Build Script
# Automatiza la compilación del proyecto iOS

echo "🚀 NeuropediaToolkit iOS - Build Script"
echo "======================================"

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Verificar si estamos en el directorio correcto
if [ ! -f "NeuropediaToolkit.xcodeproj/project.pbxproj" ]; then
    echo -e "${RED}❌ Error: No se encontró NeuropediaToolkit.xcodeproj${NC}"
    echo "   Asegúrate de ejecutar este script desde el directorio del proyecto."
    exit 1
fi

# Verificar si Xcode está instalado
if ! command -v xcodebuild &> /dev/null; then
    echo -e "${RED}❌ Error: Xcode no está instalado o no está en PATH${NC}"
    echo "   Instala Xcode desde Mac App Store."
    exit 1
fi

echo -e "${BLUE}📋 Información del sistema:${NC}"
echo "   Xcode version: $(xcodebuild -version | head -n 1)"
echo "   macOS: $(sw_vers -productVersion)"

# Limpiar build anterior
echo -e "${YELLOW}🧹 Limpiando builds anteriores...${NC}"
xcodebuild clean -project NeuropediaToolkit.xcodeproj -scheme NeuropediaToolkit

# Verificar configuración del proyecto
echo -e "${BLUE}🔍 Verificando configuración del proyecto...${NC}"

# Lista de simuladores disponibles
echo -e "${BLUE}📱 Simuladores disponibles:${NC}"
xcrun simctl list devices | grep "iPhone\|iPad" | grep -v "unavailable" | head -5

# Seleccionar simulador por defecto
SIMULATOR="iPhone 14"
DESTINATION="platform=iOS Simulator,name=$SIMULATOR,OS=latest"

echo -e "${BLUE}🎯 Compilando para: $SIMULATOR${NC}"

# Build del proyecto
echo -e "${YELLOW}⚙️ Iniciando compilación...${NC}"
xcodebuild build \
    -project NeuropediaToolkit.xcodeproj \
    -scheme NeuropediaToolkit \
    -destination "$DESTINATION" \
    -configuration Debug

BUILD_RESULT=$?

if [ $BUILD_RESULT -eq 0 ]; then
    echo -e "${GREEN}✅ Compilación exitosa!${NC}"
    echo ""
    echo -e "${BLUE}📋 Siguientes pasos:${NC}"
    echo "   1. Abrir Xcode: open NeuropediaToolkit.xcodeproj"
    echo "   2. Seleccionar simulador o dispositivo"
    echo "   3. Presionar ⌘+R para ejecutar"
    echo ""
    echo -e "${BLUE}📱 Para instalar en simulador:${NC}"
    echo "   xcrun simctl boot \"$SIMULATOR\""
    echo "   open -a Simulator"
    echo ""
else
    echo -e "${RED}❌ Error en la compilación${NC}"
    echo "   Revisa los errores mostrados arriba."
    echo "   Posibles soluciones:"
    echo "   - Verificar que Xcode esté actualizado"
    echo "   - Limpiar derived data: rm -rf ~/Library/Developer/Xcode/DerivedData"
    echo "   - Abrir proyecto en Xcode para más detalles"
    exit 1
fi

# Información adicional
echo -e "${BLUE}📚 Recursos útiles:${NC}"
echo "   - README.md: Información general del proyecto"
echo "   - INSTALL.md: Guía detallada de instalación"
echo "   - PROJECT_SUMMARY.md: Resumen técnico completo"

echo ""
echo -e "${GREEN}🎉 Build script completado!${NC}"