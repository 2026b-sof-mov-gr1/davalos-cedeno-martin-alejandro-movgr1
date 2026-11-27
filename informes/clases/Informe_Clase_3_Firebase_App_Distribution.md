# ESCUELA POLITÉCNICA NACIONAL
## FACULTAD DE INGENIERÍA DE SISTEMAS
### APLICACIONES MÓVILES - I BIMESTRE

---

# INFORME DE TRABAJO EN CLASE 3
### Integración de Google Firebase y Distribución Continua con Firebase App Distribution

* **Estudiante:** Martín Alejandro Dávalos Cedeño  
* **Fecha:** 30 de octubre de 2026  
* **Entorno de Desarrollo:** macOS (Apple Silicon), Android Studio 2026.2.1, Gradle 9.x, Android Gradle Plugin  
* **Servicio de Distribución:** Google Firebase App Distribution (`madc2026bmovgr1`)

---

## 1. Introducción y Objetivos

La presente práctica se enfocó en la fase de aseguramiento de calidad y entrega previa al lanzamiento de aplicaciones móviles. Se utilizó el servicio Firebase App Distribution de Google para implementar un flujo estructurado de distribución de binarios compilados hacia usuarios verificadores (*testers*), prescindiendo de los tiempos de revisión y restricciones de las tiendas comerciales de aplicaciones.

### Objetivos:
* **Objetivo Conceptual:** Entender la metodología de despliegue pre-lanzamiento en entornos de prueba cerrados mediante servicios en la nube de Firebase.
* **Objetivo Técnico:** Utilizar el asistente Firebase Assistant dentro de Android Studio, integrar el archivo de configuración `google-services`, compilar el paquete `app-debug.apk` con Gradle y publicarlo en la consola.
* **Objetivo Práctico:** Administrar grupos de prueba, invitaciones directas a testers y enlaces de descarga compartibles para agilizar la retroalimentación en dispositivos reales.

---

## 2. Desarrollo de la Clase y Actividades Realizadas

### 2.1. Conexión del Proyecto Mediante Firebase Assistant
En Android Studio se accedió al menú `Tools > Firebase` y se abrió la sección **App Distribution**. Se inició el proceso de sincronización con la nube (*Connect to Firebase*), enlazando el proyecto local de Android con el contenedor en la nube previamente creado **`madc2026bmovgr1`**.

### 2.2. Inyección Automática de Scripts de Gradle
A través del botón *Add App Distribution to your app* del asistente, Android Studio modificó automáticamente los archivos de compilación `build.gradle.kts` para aplicar el plugin `com.google.gms.google-services` y las dependencias del SDK de Firebase, confirmando los cambios mediante la opción **Accept Changes**.

### 2.3. Habilitación del Servicio en Firebase Console
En la consola de Firebase (`console.firebase.google.com`), dentro del apartado **Release & Monitor > App Distribution**, se aceptaron los términos de servicio para habilitar la recepción de binarios y la gestión de grupos de verificadores de confianza.

### 2.4. Compilación y Generación del Paquete APK
Desde el menú Build de Android Studio se ejecutó la acción `Build > Assemble 'app'`. La tarea Gradle `assembleDebug` completó la generación del paquete binario depurable ubicado en:
```text
app/build/outputs/apk/debug/app-debug.apk
```

### 2.5. Carga y Despliegue de la Versión 1.0 (1)
El archivo `app-debug.apk` fue cargado directamente mediante arrastre a la consola web de Firebase App Distribution. Se configuró el correo electrónico de contacto del verificador (`mdavalos025@gmail.com`), se redactaron las notas de la versión y se emitió la invitación, quedando registrado el despliegue con timestamp del 30 de octubre de 2026 a las 6:51 PM UTC-5.

---

## 3. Evidencias del Funcionamiento (Capturas de Pantalla)

### Figura 1: Firebase Assistant en Android Studio
![Firebase Assistant](recursos/RECURSOS%20INFORME%20CLASE%203/Captura%20de%20pantalla%202026-10-30%20a%20la(s)%206.29.54%E2%80%AFp.%E2%80%AFm..png)  
*Menú lateral de Android Studio con el asistente guiado para conectar la app a Firebase App Distribution.*

---

### Figura 2: Vinculación del Proyecto y Aceptación de Cambios en Gradle
![Aceptación de Cambios en Gradle](recursos/RECURSOS%20INFORME%20CLASE%203/Captura%20de%20pantalla%202026-10-30%20a%20la(s)%206.46.34%E2%80%AFp.%E2%80%AFm..png)  
*Diálogo emergente de Android Studio que inyecta los plugins y dependencias necesarias en build.gradle.kts.*

---

### Figura 3: Habilitación de App Distribution en la Consola
![Consola de App Distribution](recursos/RECURSOS%20INFORME%20CLASE%203/Captura%20de%20pantalla%202026-10-30%20a%20la(s)%206.48.18%E2%80%AFp.%E2%80%AFm..png)  
*Panel de Firebase Console en la sección Release & Monitor activando el servicio de distribución para probadores.*

---

### Figura 4: Localización y Generación del Paquete `app-debug.apk`
![Generación del APK](recursos/RECURSOS%20INFORME%20CLASE%203/Captura%20de%20pantalla%202026-10-30%20a%20la(s)%206.51.01%E2%80%AFp.%E2%80%AFm..png)  
*Estructura de directorios en build/outputs/apk/debug evidenciando el archivo compilado listo para distribución.*

---

### Figura 5: Despliegue Exitoso de la Versión 1.0 (1) en Firebase
![Despliegue en Firebase](recursos/RECURSOS%20INFORME%20CLASE%203/Captura%20de%20pantalla%202026-10-30%20a%20la(s)%206.55.23%E2%80%AFp.%E2%80%AFm..png)  
*Panel de versiones activas en Firebase App Distribution mostrando el tester asignado y el estado de la invitación.*

---

## 4. Conclusiones

1. **Aceleración del Ciclo de Pruebas:** Firebase App Distribution reduce significativamente el ciclo de retroalimentación permitiendo entregar binarios compilados a verificadores en cuestión de minutos.
2. **Automatización de Dependencias:** El asistente integrado en Android Studio automatiza la edición de scripts Gradle en Kotlin DSL, mitigando errores manuales de sincronización de dependencias.
3. **Control y Trazabilidad:** La gestión centralizada de probadores y notas de versión proporciona control riguroso sobre qué compilación exacta está siendo evaluada en cada dispositivo físico.
