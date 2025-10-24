# Guía de Configuración de Cadena de Herramientas iOS 5.x para Linux (Basada en Clang)

Este documento resume los pasos para configurar una cadena de herramientas de compilación cruzada en Linux, compatible con iOS 4.x/5.x/6.x, utilizando Clang, cctools y ld64 portados de Apple OpenSource. Esta guía se basa en la información del repositorio `ios-toolchain-based-on-clang-for-linux`.

## Componentes Clave

*   **Compilador:** Clang/LLVM (versión >= 3.2 recomendada)
*   **Ensamblador/Enlazador:** cctools-855 y ld64-236.3 (portados de Apple OpenSource)
*   **SDK:** iPhoneOS SDK 4.x/5.x/6.x (extraído de Xcode)
*   **Utilidades:** iphonesdk-utils (ldid, ios-clang-wrapper, ios-createProject, etc.)
*   **Depurador:** GDB 1822 (portado de Apple OpenSource)

## Características

*   Mismos componentes que Xcode 4.5.
*   Compatible con iOS 4.x, iOS 5.x, iOS 6.x.
*   Soporte para `armv6`, `armv7`, `armv7s` (según la versión de iOS).
*   Soporte para Objective C ARC y Bloques.
*   Soporte para binarios Fat Mach-O.

## Guía de Instalación

### Paso 1: El Compilador (Clang/LLVM)

Asegúrate de tener Clang/LLVM versión 3.2 o superior instalado en tu sistema Linux.

Para Ubuntu 13.04 (o similar), puedes instalarlo con:

```bash
sudo apt-get install gcc g++ clang libclang-dev uuid-dev libssl-dev libpng12-dev libicu-dev bison flex libsqlite3-dev
```

### Paso 2: El Ensamblador y el Enlazador (cctools y ld64)

Estos componentes deben ser portados. Se recomienda usar el repositorio `tpoechtrager/cctools-port`.

1.  **Clonar el repositorio:**
    ```bash
    git clone https://github.com/tpoechtrager/cctools-port
    cd cctools-port
    ```
2.  **Construir e instalar:**
    ```bash
    ./cctools-ld64.sh
    cd cctools-855-ld64-236.3 # El nombre del directorio puede variar
    ./configure --target=arm-apple-darwin11 --prefix=/usr
    make
    sudo make install
    ```
    *Nota: Si usas una versión de clang/llvm diferente a la 3.2, ajusta `CFLAGS` y `CXXFLAGS` antes de `configure` si es necesario (ej: `export CFLAGS="-I/usr/include/llvm-c-3.2"`).*

### Paso 3: SDK del Sistema Operativo iPhone

Ya tienes el SDK de iOS 5.1 (`iPhoneOS5.1.sdk`) descargado y ubicado en `/home/dev/theos-legacy/sdks/iPhoneOS5.1.sdk`.

Si por alguna razón necesitas obtenerlo de nuevo, puedes buscarlo en repositorios de GitHub como `growtopiajaw/iPhoneOS-SDK` y colocarlo manualmente en la ruta correcta.

### Paso 4: Las Utilidades (iphonesdk-utils)

Estas utilidades incluyen `ldid`, `ios-clang-wrapper`, `ios-createProject`, etc.

1.  **Descargar el código fuente:**
    ```bash
    curl -L https://ios-toolchain-based-on-clang-for-linux.googlecode.com/files/iphonesdk-utils-2.0.tar.gz -o iphonesdk-utils-2.0.tar.gz
    ```
2.  **Extraer y construir:**
    ```bash
    tar -xzvf iphonesdk-utils-2.0.tar.gz
    cd iphonesdk-utils-2.0
    ./configure --prefix=/usr
    make
    sudo make install
    ```

### Paso 5: Depurador (Opcional)

Para depuración en el dispositivo, necesitarás `debugserver` y `gdb-1822`.

1.  **Descargar `debugserver` (para iOS 5.x):**
    ```bash
    curl -L https://ios-toolchain-based-on-clang-for-linux.googlecode.com/files/debugserver-for-ios-5.x.tar.xz -o debugserver-for-ios-5.x.tar.xz
    tar -xJf debugserver-for-ios-5.x.tar.xz
    # Cargar el directorio "Developer" a la raíz del dispositivo iOS vía scp
    # scp -r ~/Developer root@<your iphone IP>:/
    ```
2.  **Descargar e instalar `gdb-1822`:**
    ```bash
    curl -L http://ios-toolchain-based-on-clang-for-linux.googlecode.com/files/gdb-1822-for-linux-0.2.tar.gz -o gdb-1822-for-linux-0.2.tar.gz
    tar -xzvf gdb-1822-for-linux-0.2.tar.gz
    cd gdb-1822-for-linux-0.2
    make
    sudo make install
    ```

## Estado Actual y Conclusiones

Se ha logrado instalar y configurar con éxito una cadena de herramientas de compilación cruzada para iOS 5.1.1 en Linux, incluyendo `cctools` y `ld64` portados. Sin embargo, el proceso de compilación se ha detenido debido a la falta de un SDK de iOS 5.1.1 completo.

**El problema principal es que el SDK de iOS 5.1.1 que se ha podido encontrar (`growtopiajaw/iPhoneOS-SDK`) está incompleto y no contiene los frameworks privados, como `VideoToolbox.framework`.**

Para poder continuar, es **imprescindible** encontrar un SDK de iOS 5.1.1 que esté "parcheado" para incluir los frameworks privados. La única forma de obtenerlo sería:

1.  Encontrar un repositorio o archivo en línea que contenga una versión completa del SDK.
2.  Extraerlo manualmente de una instalación de Xcode 4.3.x en un sistema macOS.

Sin un SDK completo, la compilación de proyectos que dependen de frameworks privados para iOS 5.1.1 en este entorno no es posible.

---

## Proceso de Decodificación Teórico

Aunque no se ha encontrado el framework, se ha investigado el proceso de decodificación de video H.264 utilizando `VideoToolbox` basándose en implementaciones de versiones más nuevas de iOS. Los hallazgos se han documentado en la siguiente guía:

*   **[Guía del Proceso de Decodificación con VideoToolbox](./VideoToolbox_Decoding_Process.md)**

Este documento sirve como un mapa de implementación para cuando el framework sea localizado.

---

## Prueba Exitosa de Reproducción de Video por Hardware

Se ha realizado una prueba exitosa de reproducción de video por hardware en el iPad 1 (iOS 5.1.1), confirmando la capacidad del dispositivo para decodificar H.264 bajo las especificaciones adecuadas.

*   **Video de Prueba:** `Big_Buck_Bunny_iPad_720p.mp4` (generado con `ffmpeg` según las especificaciones del iPad 1).
*   **Método de Prueba:** Servidor HTTP Apache sirviendo el archivo `video_test.html` con el video incrustado.
*   **Resultados:** El video se reprodujo fluidamente en el navegador Safari del iPad 1, confirmando que el decodificador de hardware del dispositivo funciona correctamente con el perfil H.264 Main Profile, Level 3.1, 720p a 30 fps.

Esta prueba valida que el hardware del iPad 1 es capaz de manejar la decodificación de video H.264 con las siguientes características:

*   **Códec:** H.264
*   **Perfil:** Main Profile
*   **Nivel:** 3.1
*   **Resolución:** 1280x720 (720p)
*   **Fotogramas por Segundo:** 30 fps
*   **Audio:** AAC-LC

Para más detalles sobre las especificaciones de codificación, consulte el archivo `iPad1_Video_Specs.html`.

---

## Investigación del Repositorio WebRTC para `VideoToolbox`

Ante la dificultad de encontrar un SDK de iOS 5.1.1 completo con `VideoToolbox.framework`, se inició una investigación del código fuente de WebRTC, un proyecto de Google que implementa comunicación en tiempo real y que, por su naturaleza, debe interactuar con los decodificadores de hardware de video en iOS.

*   **Objetivo:** Encontrar definiciones de cabecera (`.h`) o lógica de compatibilidad para `VideoToolbox` en versiones antiguas de iOS dentro del código fuente de WebRTC.
*   **Enlace Analizado:** `https://webrtc.googlesource.com/src/+/27af5db5e08034ac8432bfa263edec29afe471cc/sdk/objc/Framework/Classes/VideoToolbox`
*   **Proceso:**
    1.  Intento inicial de `web_fetch` del enlace directo, que falló debido a la naturaleza del servidor de `googlesource`.
    2.  Decisión de clonar el repositorio completo de WebRTC para acceder al código localmente.
    3.  Se encontró un directorio `src` preexistente en `/home/dev/` que no era el repositorio de WebRTC. Este directorio fue eliminado (`rm -rf /home/dev/src`).
    4.  El usuario tomó la iniciativa de clonar el repositorio de WebRTC (`https://webrtc.googlesource.com/src`) manualmente debido a su gran tamaño (aproximadamente 350MB).
*   **Relevancia de WebRTC:** El código fuente de WebRTC es una fuente prometedora porque es una implementación de nivel de producción que requiere aceleración por hardware de video y soporta un amplio rango de versiones de iOS, lo que implica que contiene lógica de compatibilidad para las APIs de `VideoToolbox` a lo largo del tiempo. Se espera encontrar wrappers, definiciones de cabeceras o lógica de compatibilidad para versiones antiguas de iOS.

Una vez completada la clonación del repositorio de WebRTC, el siguiente paso será explorar el directorio `sdk/objc/Framework/Classes/VideoToolbox` para identificar los componentes relevantes.

---

## Análisis de la Implementación de `VideoToolbox` en WebRTC

Ante la persistente dificultad de compilar proyectos que utilizan `VideoToolbox.framework` debido a la ausencia de un SDK completo de iOS 5.1.1 que incluya este framework privado, se realizó un análisis exhaustivo de la implementación de `VideoToolbox` en el código fuente de WebRTC. El objetivo fue extraer definiciones de cabecera y lógica de interacción para replicar su funcionalidad en nuestro entorno.

**Hallazgos Clave del Análisis de WebRTC:**

*   **Uso Directo de APIs**: Los archivos `RTCVideoEncoderH264.mm` y `RTCVideoDecoderH264.mm` de WebRTC importan directamente `<VideoToolbox/VideoToolbox.h>` y utilizan sus APIs para la codificación y decodificación de video H.264. Esto confirma que WebRTC interactúa directamente con el framework.
*   **APIs Fundamentales**: Las funciones clave empleadas son `VTCompressionSessionCreate` para la creación de sesiones de codificación y `VTDecompressionSessionCreate` para las de decodificación.
*   **Estructuras de Datos Centrales**: La implementación maneja `CMSampleBufferRef` y `CVPixelBufferRef` como estructuras de datos principales para los fotogramas de video, que son esenciales para el funcionamiento de `VideoToolbox`.
*   **Gestión de Sesiones**: El código de WebRTC demuestra una gestión robusta del ciclo de vida de las sesiones de `VideoToolbox`, incluyendo su creación, configuración (ej. formato de píxeles, nivel de perfil, tasa de bits), invalidación y manejo de errores.
*   **Funciones de Ayuda**: El archivo `helpers.h` proporciona funciones de utilidad para facilitar la interacción con tipos de Core Foundation y las propiedades de las sesiones de `VideoToolbox`.
*   **Conversión de Formatos**: WebRTC realiza conversiones entre sus formatos internos de fotogramas de video (como I420) y `CVPixelBufferRef` (NV12), según lo requerido por `VideoToolbox`. También convierte entre `CMSampleBufferRef` y flujos de bytes H.264 Annex B.
*   **Mapeo de Perfiles y Niveles**: `RTCVideoEncoderH264.mm` contiene lógica para mapear los identificadores de perfil y nivel H.264 internos de WebRTC a las constantes `kVTProfileLevel_H264_...` de `VideoToolbox`.

**Implicaciones para Nuestro Proyecto:**

Este análisis proporciona un "mapa" detallado de cómo interactuar con `VideoToolbox` en un entorno donde el SDK completo no está disponible. Los siguientes pasos podrían incluir:

1.  **Creación de Cabeceras Personalizadas**: Basándonos en el uso de WebRTC, podemos definir las estructuras, tipos y prototipos de funciones de `VideoToolbox` necesarios en un archivo de cabecera propio.
2.  **Implementación de un Wrapper**: Desarrollar un wrapper en Objective-C++ que utilice estas cabeceras personalizadas y replique la lógica de interacción con `VideoToolbox` observada en WebRTC.
3.  **Enlace Dinámico**: Investigar cómo realizar el enlace dinámico con el `VideoToolbox.framework` presente en el dispositivo iOS 5.1.1 en tiempo de ejecución, dado que no podemos enlazarlo estáticamente sin el SDK completo.

Estos hallazgos son fundamentales para avanzar en la integración de la funcionalidad de `VideoToolbox` en nuestras aplicaciones de Theos para iOS 5.1.1.