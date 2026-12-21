# Wiki de Fork Engine

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Te damos la bienvenida a la wiki de Fork Engine. Con Fork Engine
puedes echar un vistazo por dentro de un programa de Windows mientras
está en marcha: buscar valores como la salud, los puntos o la cantidad
de objetos, y vigilarlos o cambiarlos sobre la marcha. Se usa sobre
todo con juegos offline, y de paso es una buena manera de entender
cómo funciona el software por dentro.

Fork Engine es un fork comunitario de Cheat Engine, el proyecto de
Dark Byte y sus colaboradores, y lo mantiene AzeoLXC. Es un proyecto
sin donaciones: ni Patreon, ni anuncios, ni nada que comprar. Las
descargas y el código fuente están en
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Usa Fork Engine solo en programas tuyos o que tengas permiso para
> inspeccionar, a ser posible offline. Tocar juegos online perjudica a
> los demás jugadores, puede ir contra las reglas del juego y te
> puede costar la cuenta.

## Páginas

- [Acerca de](About.md) - qué es Fork Engine y en qué se diferencia de
  Cheat Engine oficial
- [Conectarse a un proceso](Attach-to-Process.md) - abrir un programa
  para poder escanearlo
- [Memory View](Memory-View.md) - el desensamblador y el editor
  hexadecimal
- [Table Extras](Table-Extras.md) - las notas que se guardan dentro de
  una cheat table
- [Lua](Lua.md) - scripts en Lua para Fork Engine
- [Auto Assembler](Auto-Assembler.md) - parches de código y hooks
- [Tutoriales](Tutorials.md) - los programas de práctica que trae
- [Pointer Scan](Pointer-Scan.md) - direcciones que aguantan un
  reinicio
- [FAQ](FAQ.md) - preguntas frecuentes y cómo resolver problemas

## Inicio rápido

1. Descarga el instalador desde la
   [página de Releases](https://github.com/AzeoLXC/fork-engine/releases)
   y ejecútalo.
2. Abre **Fork Engine (x64)** si el programa es de 64 bits o
   **Fork Engine (x86)** si es de 32 bits. Lo importante es que
   coincida con el programa, no con tu versión de Windows.
3. [Conéctate a un proceso](Attach-to-Process.md), haz un primer
   escaneo de un valor que se vea en el programa, cámbialo y vuelve a
   escanear para ir reduciendo los resultados.
