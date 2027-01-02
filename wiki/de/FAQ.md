# FAQ

## Ist Fork Engine dasselbe wie Cheat Engine?

Fork Engine ist ein Fork davon: Es basiert auf Cheat Engine von Dark
Byte und Mitwirkenden, wird aber getrennt davon von AzeoLXC gepflegt,
mit eigenem Namen, eigenem Logo, eigenem Installer und eigener
Versionsnummerierung. Tabellen, Trainer, Lua-Skripte und Plugins
bleiben kompatibel. Die Unterschiede beschreibt die Seite
[Über Fork Engine](About.md).

## Kostet es etwas? Wo ist der Spenden-Button?

Einen Spenden-Button gibt es nicht. Fork Engine ist ein Projekt ohne
Spenden: kein Patreon, keine Werbung, keine Mikrotransaktionen.
Verlangt eine Download-Seite Geld dafür, stammt sie nicht von uns.
Lade Fork Engine von der
[GitHub-Releases-Seite](https://github.com/AzeoLXC/fork-engine/releases)
herunter.

## Mein Antivirenprogramm meldet den Installer. Ist er infiziert?

Memory-Scanner und Debugger wirken auf Antivirenprogramme von Natur
aus verdächtig: Sie öffnen andere Prozesse und verändern deren
Speicher. Das löst auch bei sauberen Builds generische Erkennungen
aus. Lade Fork Engine nur von der offiziellen Releases-Seite oben
herunter und prüfe den Download anhand der veröffentlichten
`SHA256SUMS.txt`, wenn du sicher gehen möchtest. Die Datei
`SECURITY.md` im Repository beschreibt die Schritte zur Überprüfung.

## Scans finden nichts. Was läuft da schief?

Die üblichen Ursachen, in dieser Reihenfolge:

1. **Falscher Build.** Ein 64-Bit-Ziel braucht
   **Fork Engine (x64)**, ein 32-Bit-Ziel braucht
   **Fork Engine (x86)**.
2. **Falscher Werttyp.** Wird der Lebensbalken nur grafisch
   angezeigt, steckt dahinter oft ein Float-Wert und kein
   4-Byte-Integer. Versuche es mit dem Typ **All** oder suche nach
   gestiegenen beziehungsweise gesunkenen Werten statt nach einem
   exakten Wert.
3. **Die angezeigte Zahl ist gerundet.** Zeigt ein Balken 100, kann
   intern 99,6 gespeichert sein. Hier helfen Float-Scans mit der
   Option für gerundete Anzeige.
4. **Der Prozess ist geschützt.** Manche Programme, vor allem
   Online-Spiele mit Anti-Cheat, lassen sich gar nicht erst öffnen.

## Gestern ging die Adresse noch, heute stimmt sie nicht mehr.

Das ist normal: Die Daten liegen jetzt an anderer Stelle. Suche mit
dem [Pointer Scan](Pointer-Scan.md) eine Kette, die Neustarts
übersteht, oder verwende ein
[Auto Assembler](Auto-Assembler.md)-Skript, das stattdessen im Code
selbst ansetzt.

## Eine Tabelle verlangt Cheat Engine 7.x und startet nicht.

Die Versionsnummern von Fork Engine beginnen bei 0.0.1, deshalb gibt
`getCEVersion()` eine kleine Zahl wie `0.04` zurück. Skripte mit einer
harten 7.x-Versionsprüfung halten das für eine zu alte Version. Die
Funktionen sind vorhanden, das Problem ist allein die Prüfung.
Details und Umgehungsmöglichkeiten stehen auf der Seite
[Lua](Lua.md).

## Wo sind meine Cheat-Engine-Einstellungen hin?

Fork Engine speichert seine Einstellungen getrennt von der offiziellen
Cheat Engine, damit beide nebeneinander installiert sein können. Alte
Einstellungen werden nicht automatisch importiert. Stelle deine
Vorgaben einmal in Fork Engine ein, dann bleiben sie erhalten.

## Wo ist CE Share?

Standardmäßig deaktiviert. Fork Engine zeigt die
Community-Einrichtung aus dem Upstream-Projekt beim ersten Start
nicht an und lädt beim Start auch keine Serverliste von
cheatengine.org. Die CE-Share-Dateien werden trotzdem mitgeliefert:
Benenne `autorun/ceshare.lua.disabled` wieder in `ceshare.lua` um und
starte Fork Engine neu, um CE Share manuell zu aktivieren.

## Wo melde ich einen Bug oder frage um Hilfe?

Erstelle ein Issue im
[GitHub-Repository](https://github.com/AzeoLXC/fork-engine). Gib darin
deine Fork-Engine-Version an, ob du den x64- oder x86-Build verwendet
hast und was du getan hast, als der Fehler auftrat. Screenshots helfen
sehr.

Zurück zur [Startseite](Home.md).
