# ESCUELA POLITÉCNICA NACIONAL
## FACULTAD DE INGENIERÍA DE SISTEMAS
### APLICACIONES MÓVILES - I BIMESTRE

---

# INFORME DE PRÁCTICA 2 (TC03)
### Gestión Avanzada de Recursos y Calificadores en Android Studio y Flutter

* **Estudiante:** Martín Alejandro Dávalos Cedeño  
* **Fecha:** 30 de octubre de 2026  
* **Entorno de Desarrollo:** macOS (Apple Silicon), Android Studio 2026.2.1 (Rabbit 1), Flutter SDK 3.47.7, Dart 3.13.5  
* **Dispositivo Físico de Prueba:** Google Pixel 6 (Android 15 / API 35) depurado mediante ADB USB e inalámbrico  
* **Paleta Gráfica Aplicada:** Identidad Corporativa 7-Eleven (Verde `#008060`, Naranja `#EE7623`, Rojo `#EE3124`, Blanco `#FFFFFF`)

---

## 1. Introducción y Objetivos

El presente taller práctico aborda la implementación avanzada del sistema de calificadores de recursos en Android y su integración transparente con el framework multiplataforma Flutter, desarrollado íntegramente dentro del entorno Android Studio. Partiendo de la resolución estándar de strings localizada (Hola Mundo / Hello World), la práctica profundiza en la combinación ortogonal de múltiples calificadores (idioma de sistema y orientación espacial de la pantalla) para modificar dinámicamente tres propiedades clave: el mensaje de texto, el color de la tipografía y el color de fondo del lienzo, cumpliendo con la estricta jerarquía impuesta por el compilador de recursos AAPT de Android.

### Objetivos:
* **Objetivo Conceptual:** Dominar el mecanismo de resolución de recursos de Android basado en carpetas calificadas (*qualifier matching algorithm*) y la regla estricta de ordenación de calificadores (idioma siempre antes que orientación).
* **Objetivo Técnico:** Crear las carpetas de recursos `res/values`, `res/values-land`, `res/values-en` y `res/values-en-land` en Android Studio; implementar un puente bidireccional mediante `MethodChannel` en Kotlin (`createConfigurationContext`) y enlazar las vistas declarativas en Dart (`.dart`) sin recurrir a layouts rígidos en XML.
* **Objetivo Práctico:** Desplegar y validar la aplicación en un dispositivo físico Google Pixel 6 directamente desde Android Studio, verificando la rotación dinámica mediante `SystemChrome` y la alternancia de pares cromáticos inspirados en la paleta oficial de 7-Eleven.

---

## 2. Requerimientos y Matriz de Configuraciones

La guía del taller exigió que la aplicación reaccione a cuatro escenarios independientes, exhibiendo tres valores únicos por cada escenario (un texto diferente, un color de texto diferente y un color de fondo diferente):

| Escenario | Directorio Nativo `res/` | Texto Mostrado | Fondo (7-Eleven) | Color de Texto |
| :--- | :--- | :--- | :--- | :--- |
| **1. Portrait - Defecto** | `res/values/` | *Bienvenido querido usuario :)* | `#008060` *(Verde)* | `#FFFFFF` *(Blanco)* |
| **2. Landscape - Defecto** | `res/values-land/` | *Bienvenido querido usuario en horizontal :)* | `#EE7623` *(Naranja)* | `#FFFFFF` *(Blanco)* |
| **3. Portrait - Inglés** | `res/values-en/` | *Welcome, dear user :)* | `#EE3124` *(Rojo)* | `#FFFFFF` *(Blanco)* |
| **4. Landscape - Inglés** | `res/values-en-land/` | *Welcome dear user in landscape :)* | `#FFFFFF` *(Blanco)* | `#008060` *(Verde)* |

---

## 3. Desarrollo Técnico en Android Studio

### 3.1. Definición de Recursos XML en el Árbol del Proyecto
Dentro de `android/app/src/main/res/` en el explorador de Android Studio se estructuraron las cuatro carpetas con sus respectivos calificadores. En `strings.xml` se asignó el identificador `@string/tv_message` y en `colors.xml` los atributos `@color/colorBackground` y `@color/colorText`. Se respetó la regla mandatoria de Android donde el calificador de idioma (`-en`) precede siempre a la orientación (`-land`), configurando `values-en-land` y evitando el error de compilación sintáctica en AAPT.

### 3.2. Implementación del Puente Nativo en Kotlin (`MainActivity.kt`)
En el editor de Android Studio se programó la clase `MainActivity.kt` registrando el canal de plataforma `com.example.recursos/android`. Para simular los cambios de configuración sin alterar el idioma global del teléfono, se utilizó la API nativa `createConfigurationContext(config)`:
```kotlin
val config = Configuration(resources.configuration)
config.setLocale(if (isEnglish) Locale("en") else Locale("es"))
config.orientation = if (isLandscape) Configuration.ORIENTATION_LANDSCAPE else Configuration.ORIENTATION_PORTRAIT

// Android resuelve automáticamente el calificador correcto:
val localizedContext = createConfigurationContext(config)
val text = localizedContext.getString(R.string.tv_message)
val bg = localizedContext.getColor(R.color.colorBackground)
val tc = localizedContext.getColor(R.color.colorText)
```

### 3.3. Estructuración Modular de las Vistas en Dart
Toda la interfaz gráfica fue desarrollada en código Dart dentro de Android Studio, organizada modularmente:
* `lib/models/scenario.dart`: Modelo inmutable de datos (`text`, `textColor`, `backgroundColor`, `isLandscape`).
* `lib/resources/android_resources_bridge.dart`: Servicio desacoplado que invoca el `MethodChannel`.
* `lib/screens/home_screen.dart`: Widget con estado que gestiona el índice activo, invoca `SystemChrome.setPreferredOrientations` para rotar físicamente la pantalla y maneja el evento `onTap`.
* `lib/views/scenario_view.dart`: Componente visual declarativo (`.dart`) que dibuja el contenedor de color y el texto centrado con tipografía escalable.

### 3.4. Ejecución y Despliegue en el Google Pixel 6
Desde el Device Manager y el selector de dispositivos de Android Studio, se seleccionó el teléfono físico Google Pixel 6 conectado por ADB. Se ejecutó la configuración `main.dart` compilando el APK e instalándolo de forma transparente en el hardware real.

---

## 4. Banco de Preguntas y Respuestas del Taller

| # | Pregunta Formulada | Respuesta Técnica Detallada |
| :---: | :--- | :--- |
| **1** | **¿Qué es un calificador de recursos en Android?** | Es una extensión que se agrega al nombre de un directorio en `res/` (ej. `-land`, `-en`, `-night`) para que el sistema seleccione automáticamente recursos alternativos según la configuración activa del hardware o del usuario. |
| **2** | **¿Cuál es el orden estricto de los calificadores en Android?** | Android exige una jerarquía fija: Código de país e idioma (`-en`) va antes del tamaño de pantalla, y este antes de la orientación (`-land`). Por ello `values-en-land` es válido pero `values-land-en` produce un error en el compilador AAPT. |
| **3** | **¿Por qué en Flutter no se usa `activity_main.xml` para definir las vistas?** | Porque Flutter no depende del sistema de vistas imperativo de Android. Flutter dibuja directamente sobre el lienzo gráfico (Canvas/Impeller) mediante widgets declarativos en código Dart puro dentro del editor de Android Studio. |
| **4** | **¿Cómo puede el código Dart acceder a recursos nativos de `res/`?** | A través de un `MethodChannel`. Dart solicita los recursos por su nombre/contexto a la capa nativa (Kotlin/Java), donde el sistema operativo resuelve el ID de recurso y lo devuelve serializado como enteros/cadenas. |
| **5** | **¿Para qué se utiliza `createConfigurationContext` en Android?** | Permite crear un contexto con una configuración artificialmente forzada (idioma y orientación deseados) para extraer los recursos evaluados por Android sin requerir reiniciar la actividad ni cambiar los ajustes globales del teléfono. |
| **6** | **¿Cómo se rota la pantalla programáticamente en Flutter?** | Mediante la clase `SystemChrome` del paquete `services` de Flutter, invocando `SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft])` o `portraitUp`. |
| **7** | **¿Qué ventaja ofrece separar la UI en carpetas como `views`, `screens` y `models`?** | Promueve una arquitectura limpia y mantenible, facilitando pruebas unitarias de la lógica y permitiendo reutilizar componentes visuales sin acoplamiento. |
| **8** | **¿Por qué se utilizó un par de colores en cada escena con la paleta de 7-Eleven?** | Para garantizar alto contraste y legibilidad entre el fondo y el texto, alternando armónicamente los colores corporativos oficiales (verde, naranja, rojo y blanco). |

---

## 5. Evidencias del Desarrollo y Funcionamiento

### Figura 1: Implementación del Puente Nativo en Android Studio
![Implementación en Android Studio](recursos/Taller%20resources/Android_Studio_MainActivity_Codigo.png)  
*Desarrollo de MainActivity.kt en el editor de Android Studio implementando los imports de FlutterEngine, FlutterActivity y MethodChannel.*

---

### Figura 2: Escenario 1 - Portrait Defecto (Español) en Google Pixel 6
![Escenario 1](recursos/Taller%20resources/01_pixel6_7eleven_portrait_defecto.png)  
*Ejecución en Pixel 6 físico (1080x2400) resolviendo `res/values/`: Fondo verde 7-Eleven (`#008060`) con texto blanco "Bienvenido querido usuario :)".*

---

### Figura 3: Escenario 2 - Landscape Defecto (Español) en Google Pixel 6
![Escenario 2](recursos/Taller%20resources/02_pixel6_7eleven_landscape_defecto.png)  
*Ejecución en Pixel 6 físico (2400x1080) resolviendo `res/values-land/`: Rotación horizontal automática, fondo naranja 7-Eleven (`#EE7623`) y texto blanco.*

---

### Figura 4: Escenario 3 - Portrait Inglés en Google Pixel 6
![Escenario 3](recursos/Taller%20resources/03_pixel6_7eleven_portrait_ingles.png)  
*Ejecución en Pixel 6 físico (1080x2400) resolviendo `res/values-en/`: Retorno a vertical, fondo rojo 7-Eleven (`#EE3124`) y texto "Welcome, dear user :)".*

---

### Figura 5: Escenario 4 - Landscape Inglés en Google Pixel 6
![Escenario 4](recursos/Taller%20resources/04_pixel6_7eleven_landscape_ingles.png)  
*Ejecución en Pixel 6 físico (2400x1080) resolviendo `res/values-en-land/`: Calificador estricto idioma-orientación, fondo blanco (`#FFFFFF`) y texto verde (`#008060`).*

---

## 6. Conclusiones

1. **Desacoplamiento Efectivo de Recursos:** El uso de carpetas calificadas en Android permite que la lógica visual se adapte a contextos multiculturales y cambios de postura del dispositivo sin necesidad de condicionales imperativos repetitivos en el código de la vista.
2. **Interoperabilidad Híbrida Flutter-Nativo en Android Studio:** A través de `MethodChannel` es posible aprovechar la robustez de subsistemas nativos consolidados (como el motor de recursos de Android) manteniéndose dentro del flujo de desarrollo ágil y declarativo de Flutter dentro de un único IDE.
3. **Validación Rigurosa en Hardware Real:** La ejecución en el Google Pixel 6 físico evidenció la respuesta inmediata del sistema de renderizado ante eventos táctiles y transiciones de rotación física de pantalla.
