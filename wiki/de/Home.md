# Fork Engine Wiki

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Willkommen im Fork-Engine-Wiki. Mit Fork Engine kannst du in ein
laufendes Windows-Programm hineinsehen: Du suchst Werte wie
Lebenspunkte, Punktestand oder die Anzahl deiner Gegenstände und
beobachtest oder änderst sie, während das Programm läuft. Meist wird
es mit Offline-Spielen verwendet, es eignet sich aber auch gut, um zu
verstehen, wie Software im Inneren funktioniert.

Fork Engine ist ein Community-Fork von Cheat Engine (von Dark Byte und
Mitwirkenden) und wird von AzeoLXC gepflegt. Es ist ein Projekt ohne
Spenden: kein Patreon, keine Werbung und nichts zu kaufen. Downloads
und Quellcode findest du unter
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Nutze Fork Engine bitte nur für Software, die dir gehört oder die
> du untersuchen darfst, idealerweise offline. Änderungen in
> Online-Spielen gehen auf Kosten anderer Spieler, können gegen die
> Spielregeln verstoßen und zur Sperrung deines Accounts führen.

## Seiten

- [Über Fork Engine](About.md) - was Fork Engine ist und worin es sich
  von der offiziellen Cheat-Engine-Version unterscheidet
- [An einen Prozess anhängen](Attach-to-Process.md) - ein Programm
  öffnen, um es scannen zu können
- [Memory View](Memory-View.md) - der Disassembler und Hex-Editor
- [Table Extras](Table-Extras.md) - Notizen und Zusatzinformationen,
  die in einer Cheat-Tabelle gespeichert sind
- [Lua](Lua.md) - Fork Engine per Lua steuern und automatisieren
- [Auto Assembler](Auto-Assembler.md) - Code-Patches und Hooks
  schreiben
- [Tutorials](Tutorials.md) - die mitgelieferten Übungsprogramme
- [Pointer Scan](Pointer-Scan.md) - Adressen finden, die einen
  Neustart überstehen
- [FAQ](FAQ.md) - häufige Fragen und Lösungen

## Schnellstart

1. Lade den Installer von der
   [Releases-Seite](https://github.com/AzeoLXC/fork-engine/releases)
   herunter und starte ihn.
2. Starte **Fork Engine (x64)** für 64-Bit-Programme oder
   **Fork Engine (x86)** für 32-Bit-Programme. Wichtiger als deine
   Windows-Version ist, dass der Build zum Zielprogramm passt.
3. [Verbinde dich mit einem Prozess](Attach-to-Process.md), führe
   einen ersten Scan nach einem Wert aus, den du im Programm sehen
   kannst, ändere diesen Wert und scanne erneut, um die Treffer
   einzugrenzen.
