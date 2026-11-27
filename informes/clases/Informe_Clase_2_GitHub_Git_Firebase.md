# ESCUELA POLITÉCNICA NACIONAL
## FACULTAD DE INGENIERÍA DE SISTEMAS
### APLICACIONES MÓVILES - I BIMESTRE

---

# INFORME DE TRABAJO EN CLASE 2
### Configuración de Repositorio en GitHub Classroom, Control de Versiones con Git y Vinculación Inicial con Firebase

* **Estudiante:** Martín Alejandro Dávalos Cedeño  
* **Fecha:** 14 de octubre de 2026  
* **Entorno de Desarrollo:** macOS (Apple Silicon), Android Studio 2026.2.1 (Rabbit 1), Git Integration  
* **Servicio en la Nube:** Google Firebase Console (`console.firebase.google.com`)

---

## 1. Introducción y Objetivos

La presente sesión práctica tuvo como finalidad establecer los cimientos del flujo de trabajo profesional para el desarrollo de aplicaciones móviles durante el periodo académico. Se abordó desde la integración del repositorio oficial de la materia en GitHub Classroom y su gestión mediante control de versiones con Git, hasta la instalación inicial del entorno Android Studio y el aprovisionamiento de un proyecto en la nube en Google Firebase.

### Objetivos:
* **Objetivo Conceptual:** Comprender el ciclo de sincronización distribuida en Git y la arquitectura de vinculación entre un proyecto cliente Android y los servicios en la nube de Firebase.
* **Objetivo Técnico:** Clonar el repositorio remoto institucional, realizar operaciones de control de versiones (`commit` y `push`) en Android Studio, configurar el asistente de instalación con sus SDKs base y crear el proyecto en Firebase Console.
* **Objetivo Práctico:** Estructurar la carpeta de trabajo local garantizando la trazabilidad del código fuente y la preparación para la integración continua.

---

## 2. Desarrollo de la Clase y Actividades Realizadas

### 2.1. Clonación y Configuración del Repositorio en Android Studio
A través de la invitación oficial de GitHub Classroom de la materia (`2026b-sof-mov-gr1`), se asignó el repositorio personal `davalos-cedeno-martin-alejandro-movgr1`. En Android Studio se ejecutó la clonación remota mediante 'Get from VCS' utilizando el protocolo HTTPS:
```bash
git clone https://github.com/2026b-sof-mov-gr1/davalos-cedeno-martin-alejandro-movgr1.git
```
Posteriormente, se abrió el proyecto en Android Studio, se editó el archivo `README.md` en el editor integrado, y desde la pestaña de control de versiones 'Git / Commit' se efectuó el commit inicial con su correspondiente 'Push' hacia la rama remota 'origin/main'.

### 2.2. Aprovisionamiento Inicial de Android Studio (Setup Wizard)
Al iniciar Android Studio 2026.2.1 (Rabbit 1) por primera vez, se completó el asistente de bienvenida (*Setup Wizard*) seleccionando el modo de instalación **Standard**. Se aceptaron las licencias de software (`android-sdk-license`) y se descargaron los componentes fundamentales, incluyendo Android SDK Build-Tools y el emulador para la arquitectura ARM64 de macOS (`emulator-darwin_aarch64`).

### 2.3. Creación del Proyecto Base Android
En la ventana **New Project**, se seleccionó la plantilla **Empty Views Activity** para teléfonos. Se definieron los parámetros clave:
* **Nombre de la Aplicación:** `madc2026movgr1`
* **Nombre del Paquete (*Package Name*):** `com.example.madc2026movgr1`
* **Lenguaje:** Kotlin con scripts de compilación en Kotlin DSL (`build.gradle.kts`)

El proyecto se ubicó en la ruta del repositorio clonado, generando la actividad principal `MainActivity.kt` y su vista inicial `activity_main.xml`.

### 2.4. Alta y Configuración en Google Firebase Console
En el navegador web se accedió a la consola de Firebase (`console.firebase.google.com`). Se inició el asistente de creación de proyecto asignando el identificador **`madc2026bmovgr1`**. Se configuraron las opciones de Google Analytics y se finalizó la creación del entorno en la nube, dejando el contenedor listo para el registro de la aplicación Android.

---

## 3. Evidencias del Funcionamiento (Capturas de Pantalla)

### Figura 1: Repositorio en GitHub Classroom
![Repositorio en GitHub Classroom](recursos/RECURSOS%20INFORME%20CLASE%202/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%203.08.05%E2%80%AFp.%E2%80%AFm..png)  
*Vista del repositorio oficial en GitHub dentro de la organización 2026b-sof-mov-gr1 asignado al estudiante.*

---

### Figura 2: Control de Versiones y Commit Inicial en Android Studio
![Control de Versiones en Android Studio](recursos/RECURSOS%20INFORME%20CLASE%202/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%203.13.58%E2%80%AFp.%E2%80%AFm..png)  
*Edición del archivo README.md y registro del primer commit en la herramienta de Git integrada en Android Studio.*

---

### Figura 3: Asistente de Instalación de Android Studio
![Setup Wizard de Android Studio](recursos/RECURSOS%20INFORME%20CLASE%202/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%203.18.08%E2%80%AFp.%E2%80%AFm..png)  
*Selección del tipo de instalación Standard en el Android Studio Setup Wizard para descarga de SDK y emulador.*

---

### Figura 4: Creación del Proyecto `madc2026movgr1`
![Creación del Proyecto Android](recursos/RECURSOS%20INFORME%20CLASE%202/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%203.24.07%E2%80%AFp.%E2%80%AFm..png)  
*Configuración de la plantilla Empty Views Activity con nombre de paquete com.example.madc2026movgr1 en Kotlin.*

---

### Figura 5: Alta del Proyecto en la Consola de Firebase
![Proyecto en Firebase](recursos/RECURSOS%20INFORME%20CLASE%202/Captura%20de%20pantalla%202026-10-14%20a%20la(s)%203.33.05%E2%80%AFp.%E2%80%AFm..png)  
*Confirmación de la creación del proyecto en la nube madc2026bmovgr1 en console.firebase.google.com.*

---

## 4. Conclusiones

1. **Gestión de Versiones Centralizada:** La articulación de GitHub Classroom con herramientas locales garantiza un control de versiones riguroso y transparente desde el inicio del ciclo de vida del software móvil.
2. **Aprovisionamiento Eficiente del Entorno:** El asistente de configuración de Android Studio simplifica el despliegue de paquetes de herramientas de compilación y emuladores optimizados para procesadores Apple Silicon.
3. **Desacoplamiento de Servicios en la Nube:** La inicialización temprana del proyecto en Firebase establece la base arquitectónica necesaria para desacoplar servicios auxiliares (autenticación, distribución y monitoreo) de la lógica local del cliente móvil.
