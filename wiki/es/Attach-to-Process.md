# Asociarse a un proceso

Antes de escanear, Fork Engine debe abrir el programa que quieres
inspeccionar. Esto se llama asociarse a un proceso (en inglés,
*attach*).

## Abrir un proceso

1. Inicia primero el programa de destino y llévalo hasta un punto
   donde el valor que te interesa sea visible en pantalla.
2. En Fork Engine, haz clic en el botón de proceso de la esquina
   superior izquierda (el icono de la computadora) o usa
   **File > Open Process**.
3. Elige tu programa en la lista y haz clic en **Open**. Si la
   asociación se realizó correctamente, el nombre del proceso
   aparece en la parte superior de la ventana principal.

La lista muestra los programas en ejecución con sus iconos. Si el
tuyo no aparece, es posible que aún no esté en ejecución, o que se
esté ejecutando con otro usuario o con derechos de administrador. En
ese caso, ejecutar Fork Engine como administrador suele resolver el
problema.

## Elige la versión correcta

Asóciate con la versión que coincida con el programa de destino:

- Programa de 64 bits: **Fork Engine (x64)**
- Programa de 32 bits: **Fork Engine (x86)**

Si la versión no coincide, es posible que el proceso no se abra o
que los escaneos no encuentren nada, aunque el valor esté claramente
presente.

## Tu primer escaneo

1. Escribe en el campo **Value** el valor que ves en el programa y
   haz clic en **First Scan**.
2. Vuelve al programa y cambia el valor (recibe daño, gasta dinero o
   recoge un objeto).
3. Escribe el valor nuevo y haz clic en **Next Scan**. Repite el
   proceso hasta que queden solo unas pocas direcciones.
4. Haz doble clic en una dirección para agregarla a la lista de
   direcciones de la parte inferior, donde puedes congelarla o
   editarla.

Si el número exacto no es visible, tipos de escaneo como
**Increased value** o **Decreased value** funcionan sin necesidad de
conocer el número.

## Notas

- Algunos programas se protegen contra la apertura por parte de otros
  programas. Fork Engine no puede asociarse a todos los procesos, y
  eso es normal.
- Al cerrar el programa de destino termina la sesión. Las
  direcciones que encontraste pueden cambiar la próxima vez; la
  página de [Pointer Scan](Pointer-Scan.md) explica cómo encontrar
  direcciones estables.

Volver a [Inicio](Home.md).
