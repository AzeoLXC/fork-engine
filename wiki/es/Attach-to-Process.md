# Conectarse a un proceso

Antes de escanear nada, Fork Engine tiene que abrir el programa que
quieres inspeccionar. A eso se le llama conectarse a un proceso (en
inglés, *attach*).

## Abrir un proceso

1. Abre primero el programa y déjalo en un punto donde se vea en
   pantalla el valor que te interesa.
2. En Fork Engine, pulsa el botón de proceso de la esquina superior
   izquierda (el icono del PC) o ve a **File > Open Process**.
3. Elige tu programa en la lista y pulsa **Open**. Si se conectó bien,
   el nombre del proceso aparece en la parte superior de la ventana
   principal.

En la lista salen los programas en marcha con su icono. Si el tuyo no
aparece, puede que todavía no esté abierto, o que se esté ejecutando
con otro usuario o como administrador. En ese caso, abrir Fork Engine
como administrador suele resolverlo.

## Elige la build correcta

Usa la build que coincida con el programa:

- Programa de 64 bits: **Fork Engine (x64)**
- Programa de 32 bits: **Fork Engine (x86)**

Con la build equivocada puede que el proceso ni se abra, o que los
escaneos no encuentren nada aunque el valor esté ahí delante.

## Tu primer escaneo

1. Escribe en el campo **Value** el valor que ves en el programa y
   pulsa **First Scan**.
2. Vuelve al programa y cambia el valor (recibe daño, gasta dinero,
   recoge un objeto).
3. Escribe el valor nuevo y pulsa **Next Scan**. Repite hasta que
   queden solo unas pocas direcciones.
4. Haz doble clic en una dirección para pasarla a la lista de abajo,
   donde ya puedes congelarla o cambiarla.

Si el número exacto no se ve, escaneos como **Increased value** o
**Decreased value** funcionan sin saberlo.

## Notas

- Hay programas que se protegen para que no los abran. Fork Engine no
  puede conectarse a todo, y es lo normal.
- Al cerrar el programa se acaba la sesión, y las direcciones que
  encontraste pueden cambiar la próxima vez. En la página de
  [Pointer Scan](Pointer-Scan.md) se explica cómo dar con direcciones
  que se mantengan.

Volver a [Inicio](Home.md).
