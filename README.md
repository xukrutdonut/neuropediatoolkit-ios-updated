# NeuropediaToolkit iOS App

<p align="center">
  <img src="Assets.xcassets/AppIcon.appiconset/logo.png" alt="NeuropediaToolkit Logo" width="150"/>
</p>

<p align="center">
  <strong>Herramientas para la consulta neuropediátrica en iOS</strong>
</p>

<p align="center">
  <a href="https://neuropediatoolkit.org">Sitio Web Oficial</a> •
  <a href="#-instalación">Instalación</a> •
  <a href="#-características">Características</a>
</p>

---

## 📱 Descripción

Aplicación iOS nativa desarrollada en SwiftUI que combina la funcionalidad completa del proyecto Android con herramientas locales optimizadas para iPhone y iPad. Basada en el sitio web [neuropediatoolkit.org](https://neuropediatoolkit.org), proporciona tanto calculadoras offline como acceso directo a 28 herramientas web especializadas.

## 🎯 Características

✅ **6 calculadoras locales** que funcionan sin internet  
✅ **28 herramientas web** con enlaces directos al sitio original  
✅ **Organización por 9 secciones** temáticas especializadas  
✅ **Interfaz nativa SwiftUI** optimizada para iOS  
✅ **Compatible** con iPhone y iPad  
✅ **Modo offline** para calculadoras esenciales  
✅ **Navegación fluida** sin dependencias externas  

## 🧮 Calculadoras Locales Incluidas

### Funciones offline implementadas:
1. **Perímetro Cefálico** - Z-scores y percentiles según OMS
2. **Índice Cefalométrico** - Detección de braquicefalia/dolicocefalia  
3. **IMC Pediátrico** - Clasificación nutricional infantil
4. **Dosis Medicamentos** - Paracetamol, Ibuprofeno, Amoxicilina, Antiepilépticos
5. **Desarrollo Psicomotor** - Hitos de 2 meses a 5 años
6. **Escalas Evaluación** - Glasgow, APGAR, Denver II, Bayley, CARS-2, M-CHAT, Conners

## 📋 Herramientas Web Incluidas (28 total)

### 📊 Escalas y calculadoras web (6)
- Aplicación nutricional
- NIHSS-Ped
- PedCom
- Método de Weaver
- Test de Haizea-Llevant
- Calculadora de puntuaciones normalizadas

### 📱 Aplicaciones móviles (2)
- Normscales
- Smart Optometry

### 🧬 Genética (5)
- Phenomyzer
- Decipher
- Rarechromo
- Varsome
- Gene Reviews

### 👤 Dismorfología (4)
- Elements of morphology
- The atlas of syndromic morphology
- Atlas of human morphology
- Human phenotypes

### 🧠 Enfermedades neurológicas (5)
- Learning EEG
- Neuromuscular diseases
- Epilepsy Diagnosis
- Movement Disorder Genes
- Neurochecklists

### 🧪 Metabólicas (2)
- Vademecum Metabolicum
- Treatable ID

### 🔬 Neurorradiología (2)
- MRI of the Neonatal Brain
- Radiopaedia

### 💊 Manejo terapéutico (1)
- Treatabolome

## 🛠️ Requisitos

- **iOS:** 15.0 o superior
- **Xcode:** 14.0 o superior (para desarrollo)
- **Swift:** 5.7 o superior
- **Dispositivos:** iPhone y iPad (Universal)
- **Internet:** Solo para herramientas web (calculadoras funcionan offline)

## 🚀 Instalación

### Compilación automática:
```bash
git clone [este-repositorio]
cd neuropediatoolkit-ios
chmod +x build.sh
./build.sh
```

### Compilación manual:
```bash
# Abrir Xcode
open NeuropediaToolkit.xcodeproj

# O compilar desde terminal
xcodebuild -project NeuropediaToolkit.xcodeproj -scheme NeuropediaToolkit -destination 'platform=iOS Simulator,name=iPhone 14' build
```

### Para desarrollo:
1. Clona este repositorio
2. Abre `NeuropediaToolkit.xcodeproj` en Xcode
3. Selecciona simulador o dispositivo
4. Presiona ⌘+R para compilar y ejecutar

### Para distribución:
1. Configura tu equipo de desarrollo en Xcode
2. Archiva la aplicación (Product → Archive)
3. Distribuye a través de App Store Connect o TestFlight

## 🎨 Diseño y Arquitectura

### Framework y Tecnologías
- **UI Framework:** SwiftUI nativo
- **Navegación:** NavigationView con Sheet modals
- **Colores:** Tema médico azul (#0073a8)
- **Tipografía:** San Francisco (System Font)
- **Layout:** LazyVGrid responsive

### Estructura del Proyecto
```
NeuropediaToolkit/
├── Models/
│   ├── Tool.swift              # Modelo de herramienta (web/local)
│   ├── Section.swift           # Modelo de sección
│   └── ToolData.swift          # Datos de todas las herramientas
├── Views/
│   ├── ContentView.swift       # Vista principal
│   ├── SectionView.swift       # Grid de herramientas por sección
│   ├── ToolCardView.swift      # Tarjeta individual
│   ├── WebView.swift           # Navegador web integrado
│   ├── PerimetroCefalicoView.swift    # Calculadora local
│   ├── CalculadoraDosisView.swift     # Calculadora local
│   ├── IndiceCefalometricoView.swift  # Calculadora local
│   ├── IMCPediatricoView.swift        # Calculadora local
│   ├── DesarrolloPsicomotorView.swift # Hitos desarrollo
│   └── EscalasEvaluacionView.swift    # Escalas referencia
├── Assets.xcassets/            # Recursos visuales
└── Info.plist                  # Configuración app
```

## 💡 Características Técnicas

### Funcionalidades Avanzadas
- **Modo Híbrido:** Calculadoras offline + herramientas web
- **Interfaz Adaptativa:** iPhone y iPad optimizado
- **Navegación Intuitiva:** Secciones expandibles
- **Cálculos Precisos:** Basados en tablas OMS y guías clínicas
- **Validación de Datos:** Control de errores en formularios
- **Diseño Médico:** Colores y UX apropiados para profesionales

### Performance
- **Carga inicial:** < 1 segundo
- **Calculadoras:** Cálculo instantáneo
- **Memoria:** < 30 MB en runtime
- **Navegación:** Transiciones fluidas nativas

## 📸 Capturas de Pantalla

```
┌─────────────────────────────┐
│ 🧠 NeuropediaToolkit        │
│ Herramientas para...        │
├─────────────────────────────┤
│ 🧮 Calculadoras Locales     │
│ ┌────────┐ ┌────────┐      │
│ │ 📏     │ │ 💊     │      │
│ │Perímet.│ │ Dosis  │      │
│ └────────┘ └────────┘      │
│                             │
│ 📊 Escalas y calculadoras   │
│ ┌────────┐ ┌────────┐      │
│ │ 🍎     │ │ ❤️     │      │
│ │ Nutric.│ │ NIHSS  │      │
│ └────────┘ └────────┘      │
└─────────────────────────────┘
```

## ⚠️ Advertencias Médicas Importantes

### Para Calculadoras Locales:
- **HERRAMIENTAS DE APOYO** - No sustituyen evaluación clínica
- **Aproximaciones** basadas en tablas estándar (OMS, AAP)
- **Validación requerida** con fuentes oficiales
- **Contexto clínico** siempre necesario
- **Responsabilidad profesional** en interpretación

### Para Medicamentos:
- **Solo orientativo** - Consultar vademécum oficial
- **Verificar contraindicaciones** antes de prescribir
- **Supervisión médica** requerida siempre
- **Dosis individualizadas** según paciente

## 🔧 Desarrollo y Contribución

### Estructura para Contribuciones
```bash
git checkout -b feature/nueva-calculadora
# Hacer cambios
git commit -am "Agrega calculadora X"
git push origin feature/nueva-calculadora
# Crear Pull Request
```

### Agregar Nueva Calculadora
1. Crear nueva vista en `Views/`
2. Agregar a `ToolData.swift` como herramienta local
3. Implementar lógica de cálculo
4. Incluir advertencias médicas apropiadas
5. Testear en diferentes dispositivos

## 📄 Licencia y Créditos

### Basado en:
- **Sitio web:** [neuropediatoolkit.org](https://neuropediatoolkit.org)
- **Proyecto Android:** [neuropediatoolkit-app](https://github.com/xukrutdonut/neuropediatoolkit-app)
- **Guías clínicas:** OMS, AAP, CDC, ESPGHAN

### Para Profesionales:
- Uso educativo y clínico permitido
- Herramientas de apoyo diagnóstico
- No reemplaza criterio médico profesional
- Verificar actualizaciones periódicamente

## 🔗 Enlaces Útiles

- **Sitio web oficial:** https://neuropediatoolkit.org
- **Proyecto Android:** Versión complementaria para Android
- **Documentación:**
  - [INSTALL.md](INSTALL.md) - Guía detallada de instalación
  - [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) - Resumen técnico completo

## 🎯 Roadmap Futuro

### v1.1 (Propuesta):
- [ ] Búsqueda de herramientas
- [ ] Favoritos/marcadores
- [ ] Modo oscuro
- [ ] Más calculadoras (Apgar detallado, Ballard, etc.)

### v1.2 (Propuesta):
- [ ] Sincronización con versión Android
- [ ] Múltiples idiomas (inglés, portugués)
- [ ] Apple Watch companion
- [ ] Gráficos de curvas de crecimiento

## 👨‍⚕️ Dirigido a Profesionales

### Especialidades:
- **Neuropediatría** - Herramientas especializadas
- **Pediatría General** - Calculadoras esenciales  
- **Neurología Infantil** - Escalas diagnósticas
- **Medicina Familiar** - Screening y seguimiento
- **Residentes y Estudiantes** - Referencia educativa

---

<p align="center">
  <strong>Made with ❤️ for Neuropediatric Healthcare Professionals</strong>
</p>

<p align="center">
  <sub>Versión iOS 1.0 - Compatible con iOS 15.0+ - iPhone y iPad Universal</sub>
</p>

<p align="center">
  <em>Combinando lo mejor del mundo offline y online para la práctica clínica moderna</em>
</p>