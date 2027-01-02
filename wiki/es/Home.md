# Wiki de Fork Engine

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Te damos la bienvenida a la wiki de Fork Engine. Con Fork Engine
puedes examinar el interior de un programa de Windows mientras está
en ejecución: buscar valores como la salud, los puntos o la cantidad
de objetos, y observarlos o cambiarlos mientras el programa se
ejecuta. Se usa sobre todo con juegos sin conexión y también es una
buena manera de entender cómo funciona el software internamente.

Fork Engine es un fork comunitario de Cheat Engine, el proyecto de
Dark Byte y sus colaboradores, mantenido por AzeoLXC. Es un proyecto
sin donaciones: no tiene Patreon ni anuncios, y no hay nada que
comprar. Las descargas y el código fuente están en
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Usa Fork Engine solo en programas de tu propiedad o que tengas
> permiso para inspeccionar, de preferencia sin conexión. Modificar
> juegos en línea afecta a los demás jugadores, puede infringir las
> reglas del juego y puede hacer que tu cuenta sea suspendida.

## Páginas

- [Acerca de](About.md): qué es Fork Engine y en qué se diferencia de
  la versión oficial de Cheat Engine
- [Asociarse a un proceso](Attach-to-Process.md): abrir un programa
  para poder escanearlo
- [Memory View](Memory-View.md): el desensamblador y el editor
  hexadecimal
- [Table Extras](Table-Extras.md): las notas y la información
  adicional que se guardan en una tabla de trucos
- [Lua](Lua.md): cómo usar scripts de Lua en Fork Engine
- [Auto Assembler](Auto-Assembler.md): cómo escribir parches de
  código e interceptar código
- [Tutoriales](Tutorials.md): los programas de práctica incluidos
- [Pointer Scan](Pointer-Scan.md): cómo encontrar direcciones que
  siguen siendo válidas después de un reinicio
- [FAQ](FAQ.md): preguntas frecuentes y soluciones

## Inicio rápido

1. Descarga el instalador desde la
   [página de Releases](https://github.com/AzeoLXC/fork-engine/releases)
   y ejecútalo.
2. Abre **Fork Engine (x64)** si el programa es de 64 bits o
   **Fork Engine (x86)** si es de 32 bits. Lo importante es que la
   versión coincida con el programa de destino, no con tu versión de
   Windows.
3. [Asóciate a un proceso](Attach-to-Process.md), haz un primer
   escaneo de un valor visible en el programa, cambia ese valor y
   vuelve a escanear para reducir los resultados.
