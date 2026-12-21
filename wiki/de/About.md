# Über Fork Engine

Fork Engine ist ein Memory-Scanner, Debugger und Disassembler für
Windows. Du hängst es an ein laufendes Programm an, durchsuchst dessen
Speicher nach Werten und beobachtest, frierst oder änderst diese Werte
dann. Neben dem eigentlichen Scannen bringt es eine komplette
[Memory View](Memory-View.md) mit Disassembler und Debugger mit,
[Auto-Assembler](Auto-Assembler.md)-Skripte für Code-Patches, einen
[Pointer-Scanner](Pointer-Scan.md) und [Lua](Lua.md)-Scripting für
Automatisierung und Trainer.

## Woher es kommt

Fork Engine basiert auf Cheat Engine von Dark Byte und Mitwirkenden
und wird von AzeoLXC als Community-Fork betreut. Die Engine, die
Dateiformate und die Scripting-API stammen aus dem Upstream-Projekt,
und der Fork hält sie absichtlich kompatibel. Bestehende
`.CT`-Cheat-Tabellen, `.CETRAINER`-Trainer, Lua-Skripte und Plugins
funktionieren also weiter.

Was der Fork anders macht:

- Eigener Name, eigenes Logo und eigene Versionsnummerierung
  (beginnend bei 0.0.1), damit er sich nie als offizielle Version
  ausgibt.
- Ein Installer, der sowohl den x64- als auch den x86-Build enthält.
  Du kannst nur für dein eigenes Benutzerkonto oder für den ganzen
  Rechner installieren, und einen normalen Uninstaller gibt es auch.
- Keine Werbung, keine Mikrotransaktionen und keine Spenden-Buttons.
  Der Fork kommt ganz ohne Spenden aus.
- Hilfe-Links, die auf dieses Wiki und das
  [GitHub-Repository](https://github.com/AzeoLXC/fork-engine) zeigen
  statt auf die Upstream-Website.
- Einstellungen, die getrennt von der offiziellen Cheat Engine
  gespeichert werden. Beide können also nebeneinander auf demselben PC
  installiert sein. Deine alten Cheat-Engine-Einstellungen werden
  dabei nicht automatisch übernommen.

## Welchen Build brauche ich?

- **Fork Engine (x64)** für 64-Bit-Programme. Die meisten modernen
  Windows-Spiele und Apps sind 64-Bit, also ist das in der Regel die
  richtige Wahl.
- **Fork Engine (x86)** für 32-Bit-Programme, also auch für ältere
  Spiele.

Fork Engine und das Zielprogramm müssen zusammenpassen. Bleiben deine
Scans leer oder lässt sich der Prozess gar nicht erst öffnen, prüf
zuerst, ob du den richtigen Build erwischt hast. Mehr dazu steht in
der [FAQ](FAQ.md).

Zurück zu [Home](Home.md).
