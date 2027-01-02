# Memory View

In der Memory View siehst du den eigentlichen Code und den rohen
Speicher des Zielprogramms. Öffnen kannst du sie über die
Schaltfläche **Memory View** im Hauptfenster oder per Rechtsklick auf
eine Adresse und **Browse this memory region**.

## Die beiden Bereiche

- **Oben: der Disassembler.** Er zeigt den Maschinencode des Programms
  als Assembler-Anweisungen mit den Adressen auf der linken Seite. Du
  kannst scrollen, mit **Ctrl+G** zu einer Adresse springen, nach
  Anweisungen suchen und Sprüngen sowie Aufrufen folgen.
- **Unten: die Hex-Ansicht.** Rohe Bytes aus dem Speicher, rechts
  daneben eine Textspalte. Nützlich, um Datenstrukturen, Strings und
  Werte rund um eine per Scan gefundene Adresse zu prüfen.

## Was du hier tun kannst

- **Finden, was auf eine Adresse schreibt.** Klicke im Hauptfenster
  mit der rechten Maustaste auf eine Adresse und wähle
  **Find out what writes to this address**. Fork Engine setzt einen
  Breakpoint und listet die Anweisungen auf, die den Wert ändern. Das
  ist üblicherweise der erste Schritt zu einem
  [Auto Assembler](Auto-Assembler.md)-Skript, das im Code ansetzt,
  statt nur einen Wert einzufrieren.
- **Finden, was auf eine Adresse zugreift.** Gleiches Prinzip, nur
  werden auch Lesezugriffe erfasst. Das hilft, wenn du verstehen
  möchtest, wie ein Wert verwendet wird.
- **Breakpoints auf Anweisungen setzen**, um das Programm dort
  anzuhalten und Register sowie Stack zu prüfen.
- **Bytes direkt in der Hex-Ansicht ändern**, wenn du schnell etwas
  ausprobieren möchtest. Sichere deine Tabelle vorher: Ein falsches
  Byte kann das Zielprogramm zum Absturz bringen.

## Ein Wort zur Vorsicht

Der Debugger hält das Zielprogramm an. Online-Spiele und
Anti-Cheat-Systeme bemerken das, und ein angehaltener Prozess kann
außerdem Watchdogs auslösen. Beschränke das Debuggen daher auf
Offline-Programme, die du untersuchen darfst, wie auf der
[Startseite](Home.md) beschrieben.

Ergibt die Disassembly keinen Sinn, schaust du dir vermutlich Daten
statt Code an oder hast den falschen Build angehängt. Wirf einen
Blick in die [FAQ](FAQ.md).

Zurück zur [Startseite](Home.md).
