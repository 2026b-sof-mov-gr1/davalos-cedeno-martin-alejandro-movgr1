# ESCUELA POLITÉCNICA NACIONAL
## FACULTAD DE INGENIERÍA DE SISTEMAS
### APLICACIONES MÓVILES - I BIMESTRE

---

# INFORME DE TRABAJO EN CLASE 4
### Arquitectura de Proyectos Android, AndroidManifest, Configuración de Gradle, SDK Manager y Dispositivos Virtuales (AVD)

* **Estudiante:** Martín Alejandro Dávalos Cedeño  
* **Fecha:** 14 de octubre de 2026  
* **Entorno de Desarrollo:** macOS (Apple Silicon), Android Studio 2026.2.1 (Rabbit 1), Android SDK Platform 35/36/37  
* **Dispositivo Virtual (AVD):** Google Pixel 6 (API 37.0, ARM64) y Medium Phone API 37.0

---

## 1. Introducción y Objetivos

El presente informe documenta el estudio profundo de la anatomía y arquitectura estructural de un proyecto nativo en el sistema operativo Android. Se desglosan los componentes esenciales del sistema de empaquetado Gradle, el archivo de manifiesto `AndroidManifest.xml`, la administración de plataformas en el SDK Manager y el despliegue de emuladores acelerados por hardware en el Device Manager.

### Objetivos:
* **Objetivo Conceptual:** Comprender el rol de cada directorio en la arquitectura Android, la declaración de puntos de entrada en el manifiesto y el modelo de compilación modular de Gradle.
* **Objetivo Técnico:** Configurar parámetros críticos en `build.gradle.kts` (`applicationId`, `minSdk`, `targetSdk` y librerías AndroidX/Material), inspeccionar el código de `MainActivity.kt` y administrar paquetes en el SDK Manager.
* **Objetivo Práctico:** Crear y optimizar un dispositivo virtual Google Pixel 6 con aceleración nativa ARM64 y arranque en frío (*Cold Boot*).

---

## 2. Desarrollo de la Clase y Actividades Realizadas

### 2.1. Estructura Jerárquica del Proyecto en Android Studio
Se exploraron las distintas perspectivas de visualización del IDE: la vista **Android** (que agrupa `manifests`, `java` y `res`) y la vista **Project Files** (que expone la jerarquía física de archivos en disco, incluyendo carpetas de configuración interna como `.gradle`, `.idea` y `gradle/wrapper`).

### 2.2. Anatomía del Manifiesto (`AndroidManifest.xml`)
Se analizó el archivo descriptor principal `app/src/main/AndroidManifest.xml`. Se destacó la importancia del bloque `<intent-filter>` asignado a `MainActivity`, el cual contiene las etiquetas fundamentales:
* `<action android:name="android.intent.action.MAIN" />`: Define que es el punto de inicio de la aplicación.
* `<category android:name="android.intent.category.LAUNCHER" />`: Indica al lanzador del sistema que debe mostrar un icono en el menú de aplicaciones del dispositivo.

### 2.3. Lógica de Inicio en `MainActivity.kt`
Se inspeccionó la clase `MainActivity` escrita en Kotlin, analizando la función `onCreate`, la llamada a `setContentView(R.layout.activity_main)` para inflar la interfaz gráfica y el callback `ViewCompat.setOnApplyWindowInsetsListener` para gestionar el diseño moderno de borde a borde (*Edge-to-Edge*) respetando las barras del sistema (*status bar* y *navigation bar*).

### 2.4. Configuración del Sistema de Compilación Gradle (`build.gradle.kts`)
Se examinaron los scripts en Kotlin DSL. En el bloque `defaultConfig` del módulo `:app` se identificaron:
* `applicationId`: Identificador único global de la app (`com.example.madc2026movgr1`).
* `minSdk = 25`: Nivel mínimo de API soportado (Android 7.1 Nougat).
* `targetSdk = 35/36`: Versión objetivo del sistema para compatibilidad de comportamientos.
* `dependencies`: Integración de librerías esenciales como `androidx.core:core-ktx`, `androidx.appcompat`, `androidx.constraintlayout` y `com.google.android.material`.

### 2.5. Gestión del SDK de Android y Creación de Emuladores (AVD)
En `Settings > Languages & Frameworks > Android SDK` se validó la ruta local del SDK (`/Users/martin/Library/Android/sdk`) y las herramientas instaladas (Build-Tools y Android Emulator). Finalmente, en el Device Manager se configuró un nuevo dispositivo virtual basado en el hardware del **Google Pixel 6** (1080x2400 px), configurando el modo *Cold Boot* para garantizar pruebas en arranques limpios.

---

## 3. Evidencias del Funcionamiento (Capturas de Pantalla)

### Figura 1: Exploración de Archivos en Modo Project Files
![Exploración de Archivos](recursos/RECURSOS%20INFORME%20CLASE%204/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%204.18.30%E2%80%AFp.%E2%80%AFm..png)  
*Navegación del árbol completo del proyecto madc2026bmovgr1 en Android Studio.*

---

### Figura 2: Declaración de Actividad y Filtro de Intents en `AndroidManifest.xml`
![Intent Filter en Manifiesto](recursos/RECURSOS%20INFORME%20CLASE%204/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%204.31.34%E2%80%AFp.%E2%80%AFm..png)  
*Inspección de las etiquetas MAIN y LAUNCHER que rigen el arranque de la actividad principal.*

---

### Figura 3: Configuración de Dependencias y SDK en `build.gradle.kts`
![Gradle y Dependencias](recursos/RECURSOS%20INFORME%20CLASE%204/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%204.44.41%E2%80%AFp.%E2%80%AFm..png)  
*Bloque de librerías Jetpack (Core KTX, AppCompat, ConstraintLayout, Material Design) en Kotlin DSL.*

---

### Figura 4: Administración del SDK en Android Studio
![SDK Manager](recursos/RECURSOS%20INFORME%20CLASE%204/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%204.48.54%E2%80%AFp.%E2%80%AFm..png)  
*Pestaña SDK Tools evidenciando las versiones activas de Build-Tools y el Android Emulator.*

---

### Figura 5: Configuración del Dispositivo Virtual Google Pixel 6
![Device Manager Pixel 6](recursos/RECURSOS%20INFORME%20CLASE%204/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%204.57.38%E2%80%AFp.%E2%80%AFm..png)  
*Ajuste de parámetros de hardware, resolución 1080x2400 y modo Cold Boot en el Device Manager.*

---

## 4. Conclusiones

1. **El Manifiesto como Contrato del Sistema:** El archivo `AndroidManifest.xml` actúa como el contrato formal entre la aplicación y el sistema operativo Android, definiendo los puntos de entrada, seguridad y capacidades del paquete.
2. **Robustez de Kotlin DSL en Gradle:** La adopción de Kotlin DSL en `build.gradle.kts` fortalece el proceso de construcción proporcionando verificación estática de tipos y autocompletado en la gestión de librerías.
3. **Emulación Nativa de Alto Rendimiento:** La configuración adecuada de perfiles en el Device Manager (como el Google Pixel 6 con aceleración ARM64) permite simular con precisión escenarios reales de hardware y comportamiento de pantalla.
