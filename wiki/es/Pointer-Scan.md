# Pointer Scan

Las direcciones que encuentras mediante un escaneo suelen cambiar
cada vez que el programa se reinicia. Los datos cambiaron de
ubicación, así que la dirección de la sesión anterior ahora apunta a
datos sin sentido. Un **puntero** es una dirección que almacena otra
dirección, y los programas mantienen punteros estables hacia sus
objetos importantes. El escáner de punteros rastrea hacia atrás
desde la dirección que encontraste hasta un punto de partida
estable, por lo general dentro del módulo principal del programa.

## La idea en un párrafo

Tu valor de salud se encuentra en una dirección que cambia en cada
ejecución. Sin embargo, en algún lugar hay un puntero que almacena
esa dirección, y otro puntero que almacena la dirección de ese
puntero, y así sucesivamente, hasta llegar a una ubicación fija
dentro del propio archivo del programa. Esa cadena, escrita como
`game.exe+1234` más una lista de offsets, se resuelve en el lugar
correcto en cada ejecución.

## Ejecutar un escaneo

1. Primero encuentra la dirección de la manera habitual, como se
   explica en [Asociarse a un proceso](Attach-to-Process.md).
2. Haz clic derecho en ella y elige
   **Pointer scan for this address**.
3. En el primer intento, acepta los valores predeterminados. Un
   **max level** más alto encuentra cadenas más largas, pero tarda
   mucho más y devuelve muchos más resultados.
4. Cuando el escaneo termine, reinicia el programa de destino,
   vuelve a encontrar el valor en su nueva dirección y usa
   **Pointer scanner > Rescan memory** con esa dirección nueva. Las
   cadenas que siguen resolviéndose correctamente se conservan; las
   demás se descartan.
5. Repite el nuevo escaneo después de uno o dos reinicios más. Lo
   que queda suele ser una lista corta de cadenas confiables.
6. Haz doble clic en un resultado para agregarlo a tu lista de
   direcciones como una entrada de puntero.

## Consejos

- Prefiere las cadenas que comienzan en el módulo principal
  (`game.exe+...`) en lugar de las que comienzan en asignaciones del
  heap: las cadenas basadas en módulos resisten mejor los reinicios.
- Las cadenas más cortas con offsets pequeños suelen ser más
  confiables que las cadenas largas con offsets enormes.
- Realizar un nuevo escaneo con otra partida guardada u otro nivel
  es un buen filtro adicional.
- Si ninguna cadena sigue siendo válida, es posible que se acceda al
  valor mediante código y no mediante un puntero estable. La
  alternativa habitual es un script de
  [Auto Assembler](Auto-Assembler.md) que intercepte la instrucción
  que accede a él.

Volver a [Inicio](Home.md).
