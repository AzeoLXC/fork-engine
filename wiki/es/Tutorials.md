# Tutoriales

Fork Engine trae los tutoriales clásicos: pequeños programas de
práctica con valores conocidos, pensados para aprender a usar el
escáner sin tener un juego de verdad de por medio. Se abren desde el
menú **Help**:

- **Fork Engine Tutorial** - el tutorial de 32 bits; conéctate con
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - el tutorial de 64 bits;
  conéctate con **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - un par de jueguitos para practicar
  cuando lo básico ya te salga solo.

## Qué enseñan los pasos

El tutorial va recorriendo lo básico en orden:

1. Escaneos de valor exacto y cómo ir reduciendo los resultados.
2. Escaneos de valor inicial desconocido (aumentado/disminuido) para
   números que no se ven.
3. Valores float y double, como las barras de salud que no son
   números enteros.
4. Ver qué escribe en una dirección y qué hacer cuando ese código toca
   muchos objetos a la vez.
5. Punteros: valores que se mueven en cada ejecución y cómo seguirles
   la pista. La página de [Pointer Scan](Pointer-Scan.md) explica la
   forma automática de hacerlo.
6. Inyección de código con el [Auto Assembler](Auto-Assembler.md).
7. Estructuras de datos, para que desde una dirección llegues al resto
   de campos de un objeto.

## Cómo aprovecharlos al máximo

- La primera vez haz los pasos en orden: los de después dan por
  sabidos los anteriores.
- Si un escaneo no encuentra nada, comprueba primero que la build
  coincida (tutorial x86 con Fork Engine x86) y luego relee el texto
  del paso. En el [FAQ](FAQ.md) están los fallos típicos.
- Cuando un paso te salga, repítelo de otra manera. Por ejemplo,
  resuelve el de punteros a mano y luego otra vez con el escáner de
  punteros, y compara.

Cuando ya te aburra el tutorial, estás listo para un juego offline de
verdad. Empieza por [Conectarse a un proceso](Attach-to-Process.md).

Volver a [Inicio](Home.md).
