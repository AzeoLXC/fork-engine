# Wiki do Fork Engine

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Bem-vindo à wiki do Fork Engine. Com ele, você consegue ver o que
acontece dentro de um programa do Windows enquanto ele roda: encontrar
valores como vida, pontuação ou quantidade de itens e acompanhar ou
alterar esses valores em tempo real. Ele é usado principalmente em
jogos offline, mas também é um ótimo jeito de entender como um
programa funciona por dentro.

O Fork Engine é um fork da comunidade do Cheat Engine, baseado no
Cheat Engine de Dark Byte e contribuidores, e mantido por AzeoLXC. É
um projeto sem doações: sem Patreon, sem anúncios e nada para
comprar. Os downloads e o código-fonte estão em
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Use o Fork Engine só em programas que são seus ou que você tem
> permissão para inspecionar, de preferência offline. Mexer em jogos
> online afeta os outros jogadores, pode violar as regras do jogo e
> ainda render um banimento da sua conta.

## Páginas

- [Sobre](About.md) - o que é o Fork Engine e como ele difere da
  versão oficial do Cheat Engine
- [Anexar a um processo](Attach-to-Process.md) - abrir um programa e
  começar a buscar nele
- [Memory View](Memory-View.md) - o disassembler e o editor
  hexadecimal
- [Table Extras](Table-Extras.md) - notas e informações extras
  guardadas em uma cheat table
- [Lua](Lua.md) - programar o Fork Engine com Lua
- [Auto Assembler](Auto-Assembler.md) - escrever patches de código e
  hooks
- [Tutoriais](Tutorials.md) - os programas de prática embutidos
- [Pointer Scan](Pointer-Scan.md) - encontrar endereços que continuam
  valendo depois de reiniciar o programa
- [FAQ](FAQ.md) - perguntas comuns e soluções

## Início rápido

1. Baixe o instalador da
   [página de Releases](https://github.com/AzeoLXC/fork-engine/releases)
   e execute-o.
2. Abra o **Fork Engine (x64)** para programas de 64 bits ou o
   **Fork Engine (x86)** para programas de 32 bits. O que importa é
   combinar com o programa alvo, não a sua versão do Windows.
3. [Anexe a um processo](Attach-to-Process.md), faça uma primeira
   busca por um valor que você consegue ver no programa, mude esse
   valor e busque de novo para refinar os resultados.
