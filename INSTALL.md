# Guía de Instalación - NeuropediaToolkit iOS

## 📋 Requisitos Previos

### Requisitos del Sistema
- **macOS:** 12.0 (Monterey) o superior
- **Xcode:** 14.0 o superior
- **iOS:** 15.0 o superior (para deployment)
- **Simulador iOS:** 15.0+ (para testing)

### Herramientas Necesarias
1. **Xcode** - Descarga desde Mac App Store
2. **Git** - Para clonar el repositorio
3. **Cuenta de Apple Developer** (opcional, solo para distribución)

## 🚀 Instalación Paso a Paso

### 1. Clonar el Repositorio
```bash
git clone https://github.com/xukrutdonut/neuropediatoolkit-ios.git
cd neuropediatoolkit-ios
```

### 2. Abrir en Xcode
```bash
open NeuropediaToolkit.xcodeproj
```

O alternativamente:
1. Abrir Xcode
2. File → Open
3. Seleccionar `NeuropediaToolkit.xcodeproj`

### 3. Configurar el Proyecto

#### Verificar configuración del proyecto:
1. Seleccionar `NeuropediaToolkit` en el navegador de proyectos
2. En la pestaña "General":
   - **Bundle Identifier:** `com.neuropediatoolkit.ios`
   - **Deployment Target:** iOS 15.0
   - **Signing:** Automatic (para testing local)

#### Configurar equipo de desarrollo (opcional):
- Solo necesario para instalar en dispositivo físico
- En "Signing & Capabilities" → Seleccionar tu Team

### 4. Compilar y Ejecutar

#### En Simulador (Recomendado para desarrollo):
1. Seleccionar simulador iOS (ej: iPhone 14)
2. Presionar `⌘ + R` o hacer clic en "Run"

#### En Dispositivo Físico:
1. Conectar iPhone/iPad via USB
2. Seleccionar el dispositivo en Xcode
3. Presionar `⌘ + R`

## 🛠️ Configuración Avanzada

### Personalizar Bundle ID
Si necesitas cambiar el Bundle Identifier:
1. Project Navigator → NeuropediaToolkit
2. Target "NeuropediaToolkit" → General
3. Cambiar "Bundle Identifier"

### Configurar Certificados de Desarrollo
Para distribución en App Store:
1. Apple Developer Program membership
2. Certificates, Identifiers & Profiles en developer.apple.com
3. Configurar provisioning profiles

### Modificar Deployment Target
Para soportar versiones más antiguas de iOS:
1. Project Settings → Deployment Target
2. Cambiar a la versión mínima deseada (no menos de iOS 15.0)

## 📱 Testing en Diferentes Dispositivos

### Simuladores Recomendados
- iPhone 14 (6.1")
- iPhone 14 Plus (6.7")
- iPhone SE (4.7")
- iPad Air (10.9")

### Testing en Dispositivo Real
1. Habilitar "Developer Mode" en el dispositivo
2. Confiar en el certificado de desarrollo
3. Instalar y probar la aplicación

## 🔧 Solución de Problemas

### Error de Certificado
```
Error: No signing certificate found
Solución: Xcode → Preferences → Accounts → Agregar Apple ID
```

### Error de Deployment Target
```
Error: iOS version not supported
Solución: Cambiar deployment target a iOS 15.0+
```

### Error de Bundle ID
```
Error: Bundle identifier already in use
Solución: Cambiar bundle ID a uno único
```

### Problemas de Simulador
```
Error: Simulator not responding
Solución: Device → Erase All Content and Settings
```

## 📦 Build para Distribución

### Build de Debug (Testing)
```bash
# En Xcode: Product → Build
# O usar shortcut: ⌘ + B
```

### Archive para App Store
1. Product → Archive
2. Window → Organizer
3. Distribute App → App Store Connect

### Exportar IPA
1. Product → Archive
2. Distribute App → Ad Hoc/Development
3. Exportar IPA para instalación manual

## 📋 Checklist Pre-Release

- [ ] Testing en múltiples dispositivos/simuladores
- [ ] Verificar enlaces a todas las herramientas
- [ ] Comprobar interfaz en orientación landscape/portrait
- [ ] Testing de navegación web
- [ ] Verificar iconos y colores
- [ ] Performance testing
- [ ] Accessibility testing

## 🔄 Actualización del Proyecto

### Actualizar dependencias
```bash
# No hay dependencias externas - proyecto usa solo Swift/SwiftUI
```

### Actualizar para nuevas versiones de iOS
1. Xcode → Check for updates
2. Actualizar deployment target si necesario
3. Testing en nuevos simuladores

## 📚 Recursos Adicionales

### Documentación Apple
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [iOS App Development](https://developer.apple.com/ios/)
- [App Store Guidelines](https://developer.apple.com/app-store/review/guidelines/)

### Herramientas de Desarrollo
- **Xcode Simulator:** Testing en diferentes dispositivos
- **Instruments:** Performance profiling
- **Console:** Debugging logs

## 🆘 Soporte

### Recursos de Ayuda
- Apple Developer Forums
- Stack Overflow (tags: ios, swift, swiftui)
- Documentación oficial de Apple

### Contacto
- GitHub Issues para reportar bugs
- Documentación en README.md

---

## ✅ Verificación de Instalación

Para verificar que todo funciona correctamente:

1. ✅ La aplicación compila sin errores
2. ✅ Se ejecuta en simulador
3. ✅ Interfaz se muestra correctamente
4. ✅ Navegación entre secciones funciona
5. ✅ WebView carga las herramientas correctamente
6. ✅ Orientación landscape/portrait funciona

¡Ya está listo para usar NeuropediaToolkit en iOS! 🎉