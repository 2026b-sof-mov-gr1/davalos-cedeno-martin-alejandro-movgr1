# ESCUELA POLITÉCNICA NACIONAL
## FACULTAD DE INGENIERÍA DE SISTEMAS
### APLICACIONES MÓVILES - I BIMESTRE

---

# INFORME DE TALLER PRÁCTICO
### Primeros Pasos con Flutter en Android Studio: Configuración, Hola Mundo y Manejo de Assets

* **Estudiante:** Martín Alejandro Dávalos Cedeño  
* **Fecha:** 23 de octubre de 2026  
* **Entorno de Desarrollo:** macOS (Apple Silicon), Flutter SDK 3.47.7, Dart 3.13.5, Android Studio 2026.2.1 (Rabbit 1)  
* **Dispositivo de Prueba:** Emulador Android `Medium Phone API 37.0` (`sdk gphone64 arm64`)

---

## 1. Introducción y Objetivos

El presente taller práctico documenta la iniciación y configuración del entorno de desarrollo para aplicaciones móviles multiplataforma utilizando el framework **Flutter** y el lenguaje de programación **Dart** dentro del IDE **Android Studio**. Durante la práctica se cubrió desde la preparación del SDK nativo y la resolución de contingencias críticas de compilación hasta la estructuración de la interfaz visual declarativa con **Material Design 3** y la gestión de recursos gráficos.

### Objetivos:
* **Objetivo Conceptual:** Comprender la arquitectura de una app Flutter, su ciclo de empaquetado con Gradle y la configuración de recursos estáticos en `pubspec.yaml`.
* **Objetivo Técnico:** Configurar el SDK de Flutter en macOS, solventar bloqueos de procesos (*startup lock*) y resolver errores de dependencias de C++ en el NDK de Android.
* **Objetivo Comparativo:** Analizar las diferencias fundamentales entre el paradigma declarativo de Flutter y el modelo tradicional de Android basado en Java/Kotlin y XML.

---

## 2. Desarrollo del Taller y Actividades Realizadas

### 2.1. Instalación y Configuración del SDK de Flutter
Se verificó inicialmente que Android Studio contaba con los plugins de Flutter y Dart, pero el sistema carecía del binario ejecutable del SDK. Mediante Homebrew se instaló el paquete oficial:
```bash
brew install --cask flutter
```
Verificando la versión activa: **Flutter 3.47.7** con **Dart 3.13.5**.

### 2.2. Creación del Proyecto `hola_mundo`
Se generó el proyecto base en la ruta de trabajo mediante la CLI:
```bash
cd ~/Documents/Tareas
flutter create hola_mundo
```
En el archivo principal [`lib/main.dart`](../../hola_mundo/lib/main.dart) se diseñó una pantalla limpia utilizando un widget `StatelessWidget`, un contenedor `Scaffold`, barra superior `AppBar`, ícono `Icon(Icons.flutter_dash)` y títulos jerárquicos con tipografía estilizada.

### 2.3. Resolución de Incidencias en la Compilación
Durante el primer despliegue hacia Android se presentaron dos inconvenientes que fueron resueltos:
1. **Startup Lock (`Waiting for another flutter command to release the startup lock`):** Producido por una sesión anterior de Flutter en segundo plano. Se finalizó el proceso huérfano y se desbloqueó el archivo `cache/lockfile`.
2. **Corrupción del NDK (`[CXX1101] NDK at ... did not have a source.properties file`):** Ocurrió debido a una descarga inicial interrumpida del NDK de Android. Se eliminó el directorio dañado en `~/Library/Android/sdk/ndk/28.2.13676358` y se ejecutó una reconstrucción limpia, completando la descarga íntegra del **NDK 28**, **Android SDK Platform 36** y **CMake 3.22.1**.

### 2.4. Despliegue en el Emulador Android
Completada la tarea `assembleDebug` de Gradle (generando `app-debug.apk`), la aplicación fue instalada y ejecutada en el dispositivo virtual `Medium Phone API 37.0`, renderizando la pantalla de manera fluida mediante el motor gráfico **Impeller**.

---

## 3. Banco de Preguntas y Respuestas del Taller

| # | Pregunta Formulada | Respuesta Técnica Breve |
| :---: | :--- | :--- |
| **1** | **¿Cómo se hace un Hola Mundo en Flutter?** | Se crea el proyecto con `flutter create` y en `lib/main.dart` se define `main() { runApp(...) }` con un widget `MaterialApp`, `Scaffold` y `Text`. |
| **2** | **¿Se puede crear en Android Studio?** | Sí, cuenta con soporte oficial mediante los plugins de Flutter y Dart para edición, resaltado de sintaxis, depuración y control de emuladores. |
| **3** | **¿Por qué en Android Studio solo aparecía Kotlin y Java?** | Porque el asistente `New Project` crea proyectos nativos de Android y aún no se había configurado la ruta del SDK de Flutter en el sistema. |
| **4** | **¿Cómo se corre en el celular o simulador?** | En el simulador se selecciona el AVD en Android Studio y se presiona **Play (▶)**. En un teléfono físico se habilita la **Depuración por USB** (o inalámbrica) en Opciones de Desarrollador. |
| **5** | **¿Qué significa *"Waiting for another flutter command to release the startup lock"*?** | Ocurre cuando un comando previo de Flutter quedó en ejecución o en espera en la terminal, bloqueando el cerrojo interno del SDK. |
| **6** | **¿Se puede depurar por Wi-Fi con un Google Pixel?** | Sí, mediante la opción *Pair Devices Using Wi-Fi* en el Device Manager de Android Studio escaneando el código QR desde las Opciones de Desarrollador del teléfono. |
| **7** | **¿Por qué `assembleDebug` tarda tanto la primera vez?** | Porque Gradle debe descargar silenciosamente desde internet el Android Gradle Plugin, librerías base de Kotlin, CMake y el paquete completo del NDK (~1 GB). |
| **8** | **¿A qué se debía el error de NDK CXX1101?** | A una descarga interrumpida del NDK que dejó una carpeta incompleta sin el archivo `source.properties`. Se solucionó purgando la carpeta y permitiendo su re-descarga limpia. |
| **9** | **¿Cómo se inserta una imagen en Flutter?** | Vía web con `Image.network('url')` o localmente creando la carpeta `assets/images/`, registrándola en `pubspec.yaml` y llamándola con `Image.asset('ruta')`. |
| **10** | **¿`uses-material-design: true` es de Android para usar Material Design?** | Incluye la tipografía oficial de iconos de Material Design (`MaterialIcons`). No es exclusiva de Android: funciona idénticamente en iOS, Web y Escritorio. |
| **11** | **¿Para qué sirve el archivo `pubspec.yaml`?** | Es el manifiesto del proyecto (equivalente a `build.gradle` en Android o `package.json` en Node). Gestiona metadatos, paquetes externos y registro de recursos (*assets*). |
| **12** | **¿Por qué Flutter no usa archivos XML como `activity_main.xml`?** | Flutter utiliza **UI declarativa en código Dart puro**. Esto unifica lógica e interfaz en un solo archivo, elimina errores de enlace por IDs nulos y permite el **Hot Reload** instantáneo. |

---

## 4. Evidencias del Funcionamiento (Capturas del Taller)

### Figura 1: Entorno de Desarrollo y Código en Android Studio
![Entorno de Android Studio](recursos/Taller%20resources/Captura%20de%20pantalla%202026-10-23%20a%20la(s)%204.58.06%E2%80%AFp.%E2%80%AFm..png)  
*Vista del IDE con el árbol de archivos en `lib/main.dart`, el editor de código Dart, la consola de ejecución Run con Gradle y el emulador Medium Phone API 37.0 acoplado.*

---

### Figura 2: Despliegue de la Aplicación Hola Mundo en el Emulador Android
<p align="center">
  <img src="recursos/Taller%20resources/Captura%20de%20pantalla%202026-10-23%20a%20la(s)%204.59.16%E2%80%AFp.%E2%80%AFm..png" width="340" alt="App Hola Mundo en Emulador" />
</p>
<p align="center"><em>Renderizado final de la aplicación móvil en el emulador, evidenciando el AppBar "Mi Primera App", el ícono Flutter Dash y los textos tipográficos centrados.</em></p>

---

## 5. Conclusiones

1. **Eficiencia del Paradigma Declarativo:** El diseño de interfaz mediante widgets en Dart agiliza el desarrollo frente al modelo tradicional basado en XML, facilitando la refactorización y permitiendo previsualizaciones en tiempo real mediante el motor de *Hot Reload*.
2. **Aprovisionamiento de Herramientas Nativas:** Las primeras compilaciones de Flutter sobre Android demandan la descarga de herramientas especializadas (NDK y CMake). Es fundamental garantizar descargas íntegras para evitar bloqueos del compilador CXX de Gradle.
3. **Multiplataforma Real:** La integración de Material Design a través de `pubspec.yaml` evidencia que la apariencia visual en Flutter no depende del sistema operativo anfitrión, sino de su propio motor de renderizado gráfico de alto rendimiento.
