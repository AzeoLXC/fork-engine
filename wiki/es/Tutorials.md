# Tutoriales

Fork Engine incluye los programas de tutorial clásicos: pequeños
programas de práctica con valores conocidos, diseñados para aprender
a usar el escáner sin necesidad de un juego real. Ábrelos desde el
menú **Help**:

- **Fork Engine Tutorial**: el tutorial de 32 bits; asóciate con
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)**: el tutorial de 64 bits;
  asóciate con **Fork Engine (x64)**.
- **Fork Engine Tutorial Games**: un par de juegos pequeños para
  practicar cuando ya domines lo básico.

## Qué enseñan los pasos

El tutorial recorre las habilidades básicas en orden:

1. Escaneos de valor exacto y cómo reducir los resultados.
2. Escaneos de valor inicial desconocido (aumentado/disminuido) para
   números ocultos.
3. Valores float y double, como las barras de salud que no son
   números enteros.
4. Cómo ver qué escribe en una dirección y qué hacer cuando ese
   código accede a muchos objetos a la vez.
5. Punteros: valores que cambian de ubicación en cada ejecución y
   cómo rastrearlos. La página de [Pointer Scan](Pointer-Scan.md)
   explica la forma automática de hacerlo.
6. Inyección de código con el [Auto Assembler](Auto-Assembler.md).
7. Estructuras de datos, para que desde una dirección puedas llegar
   al resto de los campos de un objeto.

## Cómo aprovecharlos al máximo

- La primera vez, realiza los pasos en orden: los pasos posteriores
  suponen que ya conoces los anteriores.
- Si un escaneo no encuentra nada, primero verifica que la versión
  coincida (tutorial x86 con Fork Engine x86) y luego vuelve a leer
  el texto del paso. En el [FAQ](FAQ.md) se enumeran los problemas
  comunes.
- Cuando logres completar un paso, repítelo con otro método. Por
  ejemplo, resuelve el paso de punteros manualmente y luego otra vez
  con el escáner de punteros, y compara los resultados.

Cuando el tutorial te parezca aburrido, estarás listo para un juego
real sin conexión. Comienza con
[Asociarse a un proceso](Attach-to-Process.md).

Volver a [Inicio](Home.md).
