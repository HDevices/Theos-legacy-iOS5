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

## Configuración del Proyecto Theos

Una vez instalada la cadena de herramientas, deberás ajustar tu proyecto Theos para que la utilice.

1.  **Restablecer la variable `THEOS`:**
    Asegúrate de que tu variable de entorno `THEOS` apunte a tu instalación moderna de Theos (`/home/dev/theos`), ya que esta es una cadena de herramientas independiente.

2.  **Modificar el `Makefile` del proyecto:**
    Deberás ajustar el `Makefile` de tu proyecto (`VideoToolboxTest`) para que use los componentes de esta nueva toolchain. Esto implicará establecer variables como `CC`, `CXX`, `LD`, `SYSROOT` a las rutas correctas de los binarios y el SDK que acabas de instalar.

    Ejemplo de ajustes en `Makefile`:
    ```makefile
    TARGET = iphone:clang:latest:5.0 # O 5.1 si el SDK lo permite
    ARCHS = armv7 # O armv6 si es necesario

    # Apuntar a los binarios de la nueva toolchain
    CC = /usr/bin/clang # O la ruta completa si no está en PATH
    CXX = /usr/bin/clang++ # O la ruta completa
    LD = /usr/bin/ld # O la ruta completa
    SYSROOT = /usr/share/iPhoneOS5.0.sdk

    # ... el resto de tu Makefile ...
    ```

---
