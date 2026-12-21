# FAQ

## Ist Fork Engine dasselbe wie Cheat Engine?

Fork Engine ist ein Fork davon: Es basiert auf Cheat Engine von Dark
Byte und Mitwirkenden, wird aber getrennt von AzeoLXC betreut, mit
eigenem Namen, eigenem Logo, eigenem Installer und eigener
Versionsnummerierung. Tabellen, Trainer, Lua-Skripte und Plugins
bleiben kompatibel. Die Unterschiede stehen unter
[About](About.md).

## Kostet es etwas? Wo ist der Spenden-Button?

Den gibt es nicht, und das ist Absicht. Der Fork kommt ganz ohne
Spenden aus: kein Patreon, keine Werbung, keine Mikrotransaktionen.
Verlangt irgendwo eine Download-Seite Geld dafür, kommt sie nicht von
uns. Hol dir Fork Engine von der
[GitHub-Releases-Seite](https://github.com/AzeoLXC/fork-engine/releases).

## Mein Antivirenprogramm meldet den Installer. Ist er infiziert?

Memory-Scanner und Debugger sehen für Antivirenprogramme von Natur aus
verdächtig aus: Sie öffnen andere Prozesse und ändern deren Speicher.
Deshalb gibt es auch bei sauberen Builds gern mal generische
Warnmeldungen. Lade nur von der offiziellen Releases-Seite oben
herunter und prüf den Download gegen die veröffentlichte
`SHA256SUMS.txt`, wenn du auf Nummer sicher gehen willst. Wie das
genau geht, steht in der `SECURITY.md` im Repository.

## Scans finden nichts. Was läuft da schief?

Die üblichen Ursachen, in dieser Reihenfolge:

1. **Falscher Build.** Ein 64-Bit-Ziel braucht
   **Fork Engine (x64)**, ein 32-Bit-Ziel braucht
   **Fork Engine (x86)**.
2. **Falscher Werttyp.** Wird die Gesundheit nur als Balken angezeigt,
   steckt dahinter oft ein Float und kein 4-Byte-Integer. Versuch es
   mit dem Typ **All** oder scanne nach gestiegen/gesunken statt nach
   einem exakten Wert.
3. **Die angezeigte Zahl ist gerundet.** Ein Balken, der 100 zeigt,
   könnte intern 99,6 speichern. Float-Scans mit einer Option für
   gerundete Anzeige helfen hier.
4. **Der Prozess ist geschützt.** Manche Programme, vor allem
   Online-Spiele mit Anti-Cheat, lassen sich gar nicht erst öffnen.

## Gestern ging die Adresse noch, heute stimmt sie nicht mehr.

Das ist normal: Die Daten liegen jetzt woanders. Such mit dem
[Pointer Scan](Pointer-Scan.md) eine Kette, die Neustarts übersteht,
oder nimm ein [Auto-Assembler](Auto-Assembler.md)-Skript, das
stattdessen direkt am Code ansetzt.

## Eine Tabelle meckert, sie brauche Cheat Engine 7.x, und startet nicht.

Die Versionsnummern von Fork Engine beginnen bei 0.0.1, deshalb gibt
`getCEVersion()` eine kleine Zahl wie `0.04` zurück. Skripte mit einer
harten 7.x-Versionsprüfung halten das fälschlich für „zu alt“. Die
Funktionen sind da, nur die Prüfung ist das Problem. Details und
Workarounds stehen auf der Seite [Lua](Lua.md).

## Wo sind meine Cheat-Engine-Einstellungen hin?

Fork Engine speichert seine Einstellungen getrennt von der offiziellen
Cheat Engine, damit beide nebeneinander installiert sein können. Alte
Einstellungen werden nicht automatisch importiert. Stell also alles
einmal in Fork Engine ein, danach bleibt es gespeichert.

## Wo melde ich einen Bug oder frage um Hilfe?

Mach ein Issue im
[GitHub-Repository](https://github.com/AzeoLXC/fork-engine) auf.
Schreib dazu, welche Fork-Engine-Version du nutzt, ob du den x64- oder
x86-Build genommen hast und was du gemacht hast, als es schiefging.
Screenshots helfen enorm.

Zurück zu [Home](Home.md).
