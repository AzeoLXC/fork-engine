# Acerca de Fork Engine

Fork Engine es un escáner de memoria, debugger y desensamblador para
Windows. Lo conectas a un programa en marcha, buscas valores en su
memoria y luego los vigilas, los congelas o los cambias. Y va bastante
más allá del escaneo básico: trae una [Memory View](Memory-View.md)
completa con desensamblador y debugger, scripts de
[Auto Assembler](Auto-Assembler.md) para parchear código, un
[escáner de punteros](Pointer-Scan.md) y scripts en [Lua](Lua.md) para
automatizar cosas y crear trainers.

## De dónde viene

Fork Engine parte de Cheat Engine, de Dark Byte y sus colaboradores,
y AzeoLXC lo mantiene como fork comunitario. El motor, los formatos de
archivo y la API de scripting vienen del proyecto original, y el fork
los mantiene compatibles a propósito: las cheat tables `.CT`, los
trainers `.CETRAINER`, los scripts de Lua y los plugins de siempre
siguen funcionando.

Lo que cambia en este fork:

- Nombre, logo y numeración de versiones propios (desde la 0.0.1),
  para que nunca se confunda con la versión oficial.
- Un único instalador con las builds x64 y x86, opción de instalar
  solo para tu usuario o para todos, y un desinstalador normal.
- Sin anuncios, sin microtransacciones y sin botones de donación:
  Fork Engine es un proyecto sin donaciones.
- Los enlaces de ayuda llevan a esta wiki y al
  [repositorio de GitHub](https://github.com/AzeoLXC/fork-engine), no
  a la web original.
- La configuración se guarda aparte de la de Cheat Engine oficial,
  así que los dos pueden convivir en el mismo PC. Tus ajustes de Cheat
  Engine no se importan automáticamente.

## ¿Qué build debo ejecutar?

- **Fork Engine (x64)**, para programas de 64 bits. Casi todos los
  juegos y apps actuales de Windows son de 64 bits, así que por lo
  general es la que necesitas.
- **Fork Engine (x86)**, para programas de 32 bits, como los juegos
  más antiguos.

Fork Engine y el programa tienen que ser de la misma arquitectura. Si
los escaneos no encuentran nada o el proceso no se abre, eso es lo
primero que hay que comprobar. En el [FAQ](FAQ.md) tienes más
soluciones.

Volver a [Inicio](Home.md).
