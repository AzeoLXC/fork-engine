# Wiki Fork Engine

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Bienvenue sur le wiki de Fork Engine. Fork Engine vous permet de
fouiller dans la mémoire d'un programme Windows en cours d'exécution,
d'y trouver des valeurs comme les points de vie, le score ou le
nombre d'objets, puis de les surveiller ou de les modifier pendant
que le programme tourne. On s'en sert surtout avec des jeux hors
ligne, et c'est aussi un bon moyen de comprendre comment les
logiciels fonctionnent sous le capot.

Fork Engine est un fork communautaire de Cheat Engine, basé sur le
Cheat Engine de Dark Byte et de ses contributeurs et maintenu par
AzeoLXC. C'est un projet sans appel aux dons : pas de Patreon, pas de
publicité, rien à acheter. Les téléchargements et le code source sont
sur
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> N'utilisez Fork Engine que sur des logiciels que vous possédez ou
> que vous avez le droit d'inspecter, de préférence hors ligne.
> Modifier un jeu en ligne gâche la partie des autres joueurs, peut
> enfreindre les règles du jeu et vous faire bannir.

## Pages

- [About](About.md) - ce qu'est Fork Engine, et en quoi il diffère de
  la version officielle de Cheat Engine
- [Attach to Process](Attach-to-Process.md) - ouvrir un programme
  pour pouvoir le scanner
- [Memory View](Memory-View.md) - le désassembleur et l'éditeur
  hexadécimal
- [Table Extras](Table-Extras.md) - les notes et infos
  supplémentaires stockées dans une cheat table
- [Lua](Lua.md) - automatiser Fork Engine en Lua
- [Auto Assembler](Auto-Assembler.md) - écrire des patches de code et
  des hooks
- [Tutorials](Tutorials.md) - les programmes d'entraînement intégrés
- [Pointer Scan](Pointer-Scan.md) - trouver des adresses qui
  survivent à un redémarrage
- [FAQ](FAQ.md) - questions fréquentes et solutions

## Démarrage rapide

1. Téléchargez l'installeur depuis la
   [page Releases](https://github.com/AzeoLXC/fork-engine/releases)
   et lancez-le.
2. Lancez **Fork Engine (x64)** pour les programmes 64 bits ou
   **Fork Engine (x86)** pour les programmes 32 bits. Ce qui compte,
   c'est de correspondre au programme cible, plus que votre version
   de Windows.
3. [Ouvrez un processus](Attach-to-Process.md), lancez un premier
   scan sur une valeur visible dans le programme, faites-la changer,
   puis scannez à nouveau pour affiner les résultats.
