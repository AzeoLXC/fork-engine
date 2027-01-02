# Über Fork Engine

Fork Engine ist ein Memory-Scanner, Debugger und Disassembler für
Windows. Du verbindest es mit einem laufenden Programm, durchsuchst
dessen Speicher nach Werten und beobachtest, frierst oder änderst sie.
Neben dem reinen Scannen bietet es eine vollständige
[Memory View](Memory-View.md) mit Disassembler und Debugger,
[Auto Assembler](Auto-Assembler.md)-Skripte für Code-Patches, einen
[Pointer-Scanner](Pointer-Scan.md) und [Lua](Lua.md)-Scripting für
Automatisierung und Trainer.

## Herkunft

Fork Engine basiert auf Cheat Engine von Dark Byte und Mitwirkenden
und wird von AzeoLXC als Community-Fork gepflegt. Die Engine, die
Dateiformate und die Scripting-API stammen aus dem Upstream-Projekt;
der Fork bleibt dazu bewusst kompatibel, sodass bestehende
`.CT`-Cheat-Tabellen, `.CETRAINER`-Trainer, Lua-Skripte und Plugins
weiter funktionieren.

Was der Fork ändert:

- Eigener Name, eigenes Logo und eigene Versionsnummerierung
  (beginnend bei 0.0.1), sodass er sich nie als offizielle Version
  ausgibt.
- Ein Installer, der sowohl den x64- als auch den x86-Build enthält.
  Die Installation ist wahlweise nur für dein Benutzerkonto oder für
  den ganzen Rechner möglich, und ein normaler Uninstaller ist
  ebenfalls dabei.
- Keine Werbung, keine Mikrotransaktionen und keine Spenden-Buttons:
  Fork Engine ist ein Projekt, das keine Spenden annimmt.
- Hilfe-Links, die auf dieses Wiki und das
  [GitHub-Repository](https://github.com/AzeoLXC/fork-engine)
  verweisen statt auf die Website des Upstream-Projekts.
- Einstellungen, die getrennt von der offiziellen Cheat Engine
  gespeichert werden, sodass beide nebeneinander auf demselben PC
  laufen können. Deine bisherigen Cheat-Engine-Einstellungen werden
  nicht automatisch übernommen.

## Welchen Build brauche ich?

- **Fork Engine (x64)** für 64-Bit-Programme. Die meisten modernen
  Windows-Spiele und Apps sind 64-Bit, also ist das in der Regel die
  richtige Wahl.
- **Fork Engine (x86)** für 32-Bit-Programme, also auch für ältere
  Spiele.

Fork Engine und Zielprogramm müssen zueinander passen. Bleiben deine
Scans leer oder lässt sich der Prozess gar nicht erst öffnen, prüfe
zuerst, ob der Build zum Zielprogramm passt. Weitere Lösungen stehen
in der [FAQ](FAQ.md).

Zurück zur [Startseite](Home.md).
