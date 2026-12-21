# Pointer Scan

Las direcciones que encuentras escaneando suelen cambiar cada vez que
reinicias el programa: los datos se movieron de sitio y la dirección
de la sesión anterior ya apunta a cualquier cosa. Un **puntero** es una
dirección que guarda otra dirección, y los programas mantienen
punteros estables hacia sus objetos importantes. El escáner de
punteros retrocede desde la dirección que encontraste hasta un punto
de partida estable, normalmente dentro del módulo principal del
programa.

## La idea en un párrafo

Tu valor de salud está en una dirección que cambia en cada ejecución.
Pero en alguna parte hay un puntero que guarda esa dirección, y otro
puntero que guarda la dirección de ese puntero, y así hasta llegar a
una ubicación fija dentro del propio archivo del programa. Esa cadena,
escrita como `game.exe+1234` más una lista de offsets, apunta al lugar
correcto en cada ejecución.

## Ejecutar un escaneo

1. Encuentra primero la dirección como siempre, igual que en
   [Conectarse a un proceso](Attach-to-Process.md).
2. Haz clic derecho en ella y elige **Pointer scan for this address**.
3. La primera vez deja los valores por defecto. Un **max level** más
   alto encuentra cadenas más largas, pero tarda mucho más y devuelve
   muchísimos más resultados.
4. Cuando termine el escaneo, reinicia el programa, vuelve a encontrar
   el valor en su dirección nueva y usa
   **Pointer scanner > Rescan memory** con esa dirección. Las cadenas
   que siguen apuntando bien se quedan; el resto se descarta.
5. Repite el reescaneo tras uno o dos reinicios más. Lo que queda suele
   ser una lista corta de cadenas fiables.
6. Haz doble clic en un resultado para pasarlo a tu lista de
   direcciones como entrada de puntero.

## Consejos

- Quédate con las cadenas que empiezan en el módulo principal
  (`game.exe+...`) antes que con las que empiezan en reservas del heap:
  las de módulo aguantan mejor los reinicios.
- Las cadenas cortas con offsets pequeños suelen ser más fiables que
  las largas con offsets enormes.
- Reescanear con otra partida guardada u otro nivel es un buen filtro
  extra.
- Si no sobrevive ninguna cadena, puede que al valor se acceda desde
  el código y no haya un puntero estable. La alternativa habitual es
  un script de [Auto Assembler](Auto-Assembler.md) que parchee la
  instrucción que accede a él.

Volver a [Inicio](Home.md).
