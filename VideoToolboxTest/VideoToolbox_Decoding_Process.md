# Guía del Proceso de Decodificación con VideoToolbox

Este documento detalla el flujo de trabajo teórico para decodificar un stream de video H.264 utilizando el framework `VideoToolbox`. La información ha sido recopilada del análisis de implementaciones en versiones más modernas de iOS (específicamente iOS 8), ya que `VideoToolbox` era un framework privado en iOS 5.

El objetivo de este documento es servir como un "mapa" o guía de implementación para cuando se logre obtener una versión funcional de `VideoToolbox.framework` para iOS 5.1.1 en la arquitectura `armv7`.

---

## Proceso de Decodificación Paso a Paso

El proceso se puede dividir en dos fases principales: **Configuración** (leer las propiedades del video y preparar el decodificador) y **Decodificación** (procesar los fotogramas).

### Fase 1: Configuración de la Sesión

1.  **Parsear el Flujo en Unidades NAL (Network Abstraction Layer Units):**
    *   El stream H.264 está compuesto por paquetes llamados NALUs. Cada NALU está precedido por un código de inicio (`0x00000001`).
    *   El primer paso es leer el flujo de bytes (desde un archivo o red) y separar estas NALUs.

2.  **Extraer Parameter Sets (SPS y PPS):**
    *   Se deben identificar y extraer dos NALUs especiales que definen los parámetros del video:
        *   **SPS (Sequence Parameter Set):** Contiene información global como resolución, perfil y nivel de H.264.
        *   **PPS (Picture Parameter Set):** Contiene información adicional para la codificación de los fotogramas.
    *   Estos paquetes son fundamentales y se usan para configurar el decodificador.

3.  **Crear `CMVideoFormatDescription`:**
    *   Con los bytes del SPS y el PPS, se utiliza la función `CMVideoFormatDescriptionCreateFromH264ParameterSets`.
    *   Esta función crea un objeto opaco que describe completamente el formato del video para que el sistema lo entienda.

4.  **Crear `VTDecompressionSession`:**
    *   Este es el objeto principal que representa al decodificador por hardware.
    *   Se crea llamando a `VTDecompressionSessionCreate`.
    *   **Parámetros clave:**
        *   La `CMVideoFormatDescription` creada en el paso anterior.
        *   Un diccionario de atributos del búfer de destino (formato de píxeles, tamaño, etc.).
        *   Un **callback**: una función que el sistema ejecutará automáticamente cada vez que un fotograma sea decodificado con éxito.
    *   El resultado es una referencia a la sesión (`VTDecompressionSessionRef`).

### Fase 2: Bucle de Decodificación

5.  **Enviar Fotogramas a Decodificar:**
    *   Se leen las NALUs restantes del flujo, que corresponden a los fotogramas de video (tipos IDR o Slice).
    *   Cada NALU de fotograma se debe empaquetar en un `CMSampleBuffer`.
    *   Este `CMSampleBuffer` se envía al decodificador de forma asíncrona usando la función `VTDecompressionSessionDecodeFrame`.

6.  **Recibir Fotogramas Decodificados (en el Callback):**
    *   Cuando `VideoToolbox` termina de procesar un fotograma, invoca la función callback definida durante la creación de la sesión.
    *   **Parámetros recibidos en el callback:**
        *   `CVImageBufferRef` (también conocido como `CVPixelBufferRef`): Este es el fotograma de video decodificado, en formato de píxeles crudos (ej. YUV o BGRA).
        *   Un timestamp de presentación.
        *   Un flag de estado para saber si hubo errores.

7.  **Utilizar el Fotograma Decodificado:**
    *   El `CVImageBufferRef` recibido es la imagen final.
    *   A partir de aquí, se puede convertir a un formato de imagen (`UIImage`), renderizar en una capa de `AVFoundation` (`AVSampleBufferDisplayLayer`), o subir a una textura de OpenGL para su visualización.

---

## Obstáculo Principal

Aunque este proceso define el "cómo", seguimos enfrentando el obstáculo del "con qué". Para implementar estos pasos, es **imprescindible** contar con:

1.  El fichero de librería `VideoToolbox.framework/VideoToolbox` compilado para `armv7`.
2.  Los ficheros de cabecera (`.h`) correspondientes que definen las funciones (`VTDecompressionSessionCreate`, etc.) y los tipos de datos (`VTDecompressionSessionRef`, etc.) para el SDK de iOS 5.1.1.
