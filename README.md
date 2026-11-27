# Aplicaciones Móviles - GR1 (2026B)
### Escuela Politécnica Nacional - Facultad de Ingeniería de Sistemas

* **Estudiante:** Martín Alejandro Dávalos Cedeño
* **Repositorio Oficial:** `davalos-cedeno-martin-alejandro-movgr1`
* **Entorno Principal:** Android Studio 2026.2.1 (Rabbit 1), Flutter SDK 3.47.7, Dart 3.13.5
* **Dispositivos de Prueba:** Google Pixel 6 (Android 15) & Emulador Android `Medium Phone API 37.0`

---

## 📁 Estructura del Repositorio

El repositorio se encuentra organizado de forma modular, conteniendo tanto el código fuente de los proyectos como la documentación e informes académicos con sus respectivas evidencias gráficas:

```text
davalos-cedeno-martin-alejandro-movgr1/
├── README.md                                    # Documentación general del repositorio
├── .gitignore                                   # Filtro de artefactos temporales y compilados
│
├── app_seguridad/                               # [Proyecto Mockups] App de Seguridad y Geolocalización
│   ├── lib/main.dart                            # Punto de entrada y tema oscuro
│   ├── lib/screens/                             # Pantallas: Login, OTP, MapHome, Settings, InstantStory, InstantLocation
│   ├── lib/widgets/                             # Widgets: QuickContactsCard (CRUD), SecurityAlertDialog, DarkMapPainter
│   ├── lib/services/                            # ContactService (operaciones CRUD para Amigos rápidos)
│   └── lib/models/                              # Modelo Contact
│
├── hola_mundo/                                  # [Práctica 1] App base Flutter y manejo de assets
│   ├── lib/main.dart                            # Interfaz declarativa en Material Design 3
│   └── pubspec.yaml                             # Manifiesto de paquetes y recursos
│
├── madc2026bmovgr1/                             # [Práctica 2 - TC03] Recursos y Calificadores
│   ├── android/app/src/main/res/                # Calificadores nativos (values, values-land, values-en, values-en-land)
│   ├── android/app/src/main/kotlin/.../         # MainActivity.kt (MethodChannel y createConfigurationContext)
│   └── lib/                                     # Arquitectura modular en Dart (models, resources, screens, views)
│
├── madc2026movgr1/                              # [Clases 2, 3, 4] Proyecto Android Nativo
│   ├── app/src/main/                            # Código Kotlin, temas, manifiesto y recursos nativos
│   ├── app/google-services.json                 # Integración con Google Firebase Console
│   └── app/build.gradle.kts                     # Configuración de compilación con Gradle Kotlin DSL
│
└── informes/                                    # Documentación técnica e informes académicos
    ├── clases/                                  # Informes de trabajo en clase (Word y Markdown)
    │   ├── Informe_Clase_2_GitHub_Git_Firebase.md (.docx)
    │   ├── Informe_Clase_3_Firebase_App_Distribution.md (.docx)
    │   ├── Informe_Clase_4_Arquitectura_Android_Gradle_AVD.md (.docx)
    │   └── recursos/                            # Evidencias y capturas de pantalla de clases
    └── talleres/                                # Informes de prácticas y talleres
        ├── Informe_Practica_1_Flutter_HolaMundo.md (.docx)
        ├── Informe_Practica_2_Gestion_Avanzada_Recursos_Calificadores.md (.docx)
        └── recursos/                            # Capturas de Android Studio y Google Pixel 6
```

---

## 🚀 Proyectos Incluidos

### 1. `hola_mundo` (Práctica 1)
* **Objetivo:** Primeros pasos con el framework Flutter dentro de Android Studio, estructuración de widgets con Material Design 3 y manejo de recursos gráficos (*assets*).
* **Solución de contingencias:** Resolución de *startup locks* en macOS y aprovisionamiento limpio del NDK 28 y CMake 3.22.1.

### 2. `madc2026bmovgr1` (Práctica 2 - TC03)
* **Objetivo:** Implementación del sistema de calificadores de recursos de Android y su consumo desde Flutter mediante `MethodChannel`.
* **Características Clave:**
  * Uso de las carpetas `res/values/`, `res/values-land/`, `res/values-en/` y `res/values-en-land/`.
  * Precedencia estricta de calificadores impuesta por el compilador AAPT (idioma antes que orientación).
  * Extracción de recursos mediante `createConfigurationContext` en Kotlin sin alterar la configuración del sistema.
  * Rotación dinámica mediante `SystemChrome` en Flutter y alternancia de pares cromáticos con la paleta de **7-Eleven**.

### 3. `madc2026movgr1` (Clases 2, 3 y 4)
* **Objetivo:** Fundamentos de arquitectura de software en Android nativo.
* **Características Clave:**
  * Control de versiones Git integrado en Android Studio.
  * Vinculación con **Google Firebase Console** y distribución de APKs vía **Firebase App Distribution**.
  * Análisis de la estructura de Gradle, AndroidManifest.xml, SDK Manager y Device Manager.

---

## 🛠️ Instrucciones de Ejecución en Android Studio

1. **Clonar o abrir el repositorio:**
   * Abrir Android Studio y seleccionar **File > Open...**
   * Seleccionar la carpeta del proyecto a ejecutar (`hola_mundo/`, `madc2026bmovgr1/` o `madc2026movgr1/`).
2. **Proyectos Flutter (`hola_mundo` y `madc2026bmovgr1`):**
   * Ejecutar la sincronización de dependencias (`flutter pub get`).
   * Seleccionar el dispositivo objetivo (Google Pixel 6 o Emulador AVD).
   * Presionar **Run (▶)** para compilar y desplegar con motor gráfico Impeller.
3. **Proyecto Android Nativo (`madc2026movgr1`):**
   * Sincronizar Gradle (*Sync Project with Gradle Files*).
   * Compilar mediante la tarea `assembleDebug` o ejecutar directamente en el dispositivo físico.
