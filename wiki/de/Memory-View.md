# Memory View

Hier schaust du dir den eigentlichen Code und den rohen Speicher des
Zielprogramms an. Öffnen kannst du die Memory View über den Button
**Memory View** im Hauptfenster oder per Rechtsklick auf eine Adresse
mit **Browse this memory region**.

## Die beiden Bereiche

- **Oben: der Disassembler.** Er zeigt den Maschinencode des Programms
  als Assembler-Anweisungen, die Adressen stehen links daneben. Du
  kannst scrollen, mit **Ctrl+G** zu einer Adresse springen, nach
  Anweisungen suchen und Sprüngen und Aufrufen folgen.
- **Unten: die Hex-Ansicht.** Rohe Bytes aus dem Speicher, rechts
  daneben eine Textspalte. Praktisch, um dir Datenstrukturen, Strings
  und Werte rund um eine Adresse anzusehen, die du per Scan gefunden
  hast.

## Was du hier tun kannst

- **Finden, was auf eine Adresse schreibt.** Rechtsklick auf eine
  Adresse im Hauptfenster, dann
  **Find out what writes to this address**. Fork Engine setzt einen
  Breakpoint und listet die Anweisungen auf, die den Wert ändern.
  Damit fängt man üblicherweise an, wenn man ein
  [Auto-Assembler](Auto-Assembler.md)-Skript schreiben will, das
  direkt am Code ansetzt statt nur einen Wert einzufrieren.
- **Finden, was auf eine Adresse zugreift.** Gleiches Prinzip, nur
  werden auch Lesezugriffe mit erfasst. Hilfreich, wenn du verstehen
  willst, wofür ein Wert überhaupt benutzt wird.
- **Breakpoints auf Anweisungen setzen**, damit das Programm genau
  dort anhält und du dir Register und Stack ansehen kannst.
- **Bytes direkt in der Hex-Ansicht ändern**, wenn du mal schnell
  etwas ausprobieren willst. Speichere deine Tabelle vorher: Ein
  falsches Byte, und das Zielprogramm stürzt ab.

## Ein Wort zur Vorsicht

Der Debugger hält das Zielprogramm an. Online-Spiele und
Anti-Cheat-Systeme merken das, und ein angehaltener Prozess kann
außerdem Watchdogs auslösen. Debugge also nur Offline-Programme, die
du untersuchen darfst, wie auf der Seite [Home](Home.md) beschrieben.

Sieht die Disassembly nach Kauderwelsch aus, schaust du dir vermutlich
Daten statt Code an, oder du hast den falschen Build angehängt. Schau
in die [FAQ](FAQ.md).

Zurück zu [Home](Home.md).
