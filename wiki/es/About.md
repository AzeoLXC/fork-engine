# Acerca de Fork Engine

Fork Engine es un escáner de memoria, un depurador y un
desensamblador para Windows. Lo asocias a un programa en ejecución,
buscas valores en su memoria y luego los observas, los congelas o
los cambias. Además del escaneo básico, incluye una
[Memory View](Memory-View.md) completa con desensamblador y
depurador, scripts de [Auto Assembler](Auto-Assembler.md) para
aplicar parches de código, un [escáner de punteros](Pointer-Scan.md)
y scripts en [Lua](Lua.md) para automatizar tareas y crear trainers.

## Origen

Fork Engine está basado en Cheat Engine, de Dark Byte y sus
colaboradores, y AzeoLXC lo mantiene como un fork comunitario. El
motor, los formatos de archivo y la API de scripting provienen del
proyecto original, y el fork los mantiene compatibles de forma
intencional: las tablas de trucos `.CT`, los trainers `.CETRAINER`,
los scripts de Lua y los complementos existentes siguen funcionando.

Lo que cambia en este fork:

- Nombre, logotipo y numeración de versiones propios (desde la
  0.0.1), para que nunca se presente como la versión oficial.
- Un solo instalador con las versiones x64 y x86, con la opción de
  instalarlo solo para tu usuario o para todos los usuarios, y un
  desinstalador normal.
- Sin anuncios, sin microtransacciones y sin botones de donación:
  Fork Engine es un proyecto sin donaciones.
- Los enlaces de ayuda llevan a esta wiki y al
  [repositorio de GitHub](https://github.com/AzeoLXC/fork-engine),
  no al sitio web original.
- La configuración se guarda por separado de la de Cheat Engine
  oficial, de modo que ambos pueden coexistir en la misma
  computadora. Tu configuración anterior de Cheat Engine no se
  importa automáticamente.

## ¿Qué versión debo ejecutar?

- **Fork Engine (x64)** para programas de 64 bits. La mayoría de los
  juegos y aplicaciones actuales de Windows son de 64 bits, así que
  por lo general es la versión que necesitas.
- **Fork Engine (x86)** para programas de 32 bits, incluidos los
  juegos más antiguos.

Fork Engine y el programa de destino deben coincidir. Si los
escaneos no encuentran nada o el proceso no se abre, lo primero que
debes verificar es que la versión sea la correcta. En el
[FAQ](FAQ.md) encontrarás más soluciones.

Volver a [Inicio](Home.md).
