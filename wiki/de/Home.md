# Fork Engine Wiki

[English](../Home.md) | [简体中文](../zh-CN/Home.md) | [Español](../es/Home.md) | [Deutsch](../de/Home.md) | [日本語](../ja/Home.md) | [Français](../fr/Home.md) | [Português (Brasil)](../pt-BR/Home.md) | [Русский](../ru/Home.md) | [한국어](../ko/Home.md) | [Bahasa Indonesia](../id/Home.md)

Willkommen im Fork-Engine-Wiki. Mit Fork Engine kannst du einem
laufenden Windows-Programm unter die Haube schauen: Du suchst Werte
wie Gesundheit, Punkte oder die Anzahl deiner Items und beobachtest
oder änderst sie, während das Programm läuft. Die meisten nutzen es
für Offline-Spiele, es eignet sich aber auch gut, um zu verstehen,
wie Software im Inneren funktioniert.

Fork Engine ist ein Community-Fork von Cheat Engine (von Dark Byte und
Mitwirkenden) und wird von AzeoLXC betreut. Spenden gibt es hier
nicht: kein Patreon, keine Werbung und auch sonst nichts zu kaufen.
Downloads und Quellcode findest du unter
[github.com/AzeoLXC/fork-engine](https://github.com/AzeoLXC/fork-engine).

> Nutze Fork Engine bitte nur mit Software, die dir gehört oder die
> du untersuchen darfst, am besten offline. Wer in Online-Spielen
> etwas verändert, geht das auf Kosten anderer Spieler und verstößt
> womöglich gegen die Spielregeln. Außerdem riskiert man, dass der
> eigene Account gesperrt wird.

## Seiten

- [About](About.md) - was Fork Engine ist und worin es sich von der
  offiziellen Cheat-Engine-Version unterscheidet
- [Attach to Process](Attach-to-Process.md) - ein Programm öffnen, um
  es scannen zu können
- [Memory View](Memory-View.md) - der Disassembler und Hex-Editor
- [Table Extras](Table-Extras.md) - Notizen und Zusatzinfos, die in
  einer Cheat-Tabelle gespeichert sind
- [Lua](Lua.md) - Fork Engine per Lua steuern und automatisieren
- [Auto Assembler](Auto-Assembler.md) - Code-Patches und Hooks
  schreiben
- [Tutorials](Tutorials.md) - die eingebauten Übungsprogramme
- [Pointer Scan](Pointer-Scan.md) - Adressen finden, die einen
  Neustart überstehen
- [FAQ](FAQ.md) - häufige Fragen und Lösungen

## Schnellstart

1. Lade den Installer von der
   [Releases-Seite](https://github.com/AzeoLXC/fork-engine/releases)
   herunter und starte ihn.
2. Starte **Fork Engine (x64)** für 64-Bit-Programme oder
   **Fork Engine (x86)** für 32-Bit-Programme. Entscheidend ist, dass
   der Build zum Zielprogramm passt, nicht deine Windows-Version.
3. [Häng dich an einen Prozess](Attach-to-Process.md), scanne einen
   Wert, den du im Programm sehen kannst, ändere diesen Wert und
   scanne erneut, um die Treffer einzugrenzen.
