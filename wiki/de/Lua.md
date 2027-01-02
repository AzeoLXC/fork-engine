# Lua

Fork Engine enthält Lua: Tabellen und Trainer können damit Scans
automatisieren, eigene Fenster erstellen, auf Hotkeys reagieren und
Berechnungen ausführen, für die eine einfache Adressliste nicht
ausreicht. Fragt dich eine Tabelle beim Öffnen, ob sie ein Lua-Skript
ausführen darf, ist genau ein solches Skript gemeint.

## Wo Skripte liegen

- **Table > Show Cheat Table Lua Script** öffnet das in der aktuellen
  Tabelle gespeicherte Skript zum Bearbeiten. Es wird ausgeführt,
  sobald die Tabelle geladen wird (nach einer Rückfrage, sofern du
  diese nicht abgeschaltet hast).
- **Memory View > Tools > Lua Engine** öffnet eine interaktive
  Konsole, um Funktionen direkt am angehängten Prozess auszuprobieren.
- [Auto Assembler](Auto-Assembler.md)-Skripte können Lua auch über
  den Block `{$lua}` aufrufen.

## Hinweis zur Version

Fork Engine hat seine eigene Versionsnummerierung, beginnend bei
0.0.1. `getCEVersion()` gibt deshalb eine kleine Zahl zurück (zum
Beispiel `0.04` für Version 0.0.2) und nicht die 7.x-Werte der
offiziellen Cheat Engine. Skripte, die `getCEVersion()` gegen ein
7.x-Minimum prüfen, halten Fork Engine für zu alt. Schreibst du
Skripte für Fork Engine, prüfe lieber, ob die benötigten Funktionen
vorhanden sind, statt eine Mindestversion zu verlangen, oder erlaube
den Bereich 0.0x ausdrücklich.

Die Funktionsnamen bleiben aus Kompatibilitätsgründen unverändert:
`getCEVersion`, `getCheatEngineDir` und ähnliche behalten ihre
ursprünglichen Namen, damit bestehende Skripte weiter funktionieren.

## Häufige Funktionen

Ein kleiner Ausschnitt aus der API:

```lua
local hp = readInteger("game.exe+1234")   -- einen 4-Byte-Wert lesen
writeInteger("game.exe+1234", 999)        -- ihn zurückschreiben
print(getCEVersion())                     -- Version von Fork Engine
local list = getAddressList()             -- die Adressliste
local rec = list.getMemoryRecordByDescription("Lebenspunkte")
rec.Active = true                         -- diesen Eintrag einfrieren
```

Für das Lesen und Schreiben gibt es je nach Datengröße eigene
Funktionen: `readByte`, `readSmallInteger`, `readInteger`,
`readQword`, `readFloat`, `readDouble`, `readString` und die
entsprechenden `write...`-Funktionen. Adressen können Zahlen sein
oder Strings, die der Symbol-Handler versteht, etwa
`"game.exe+1234"` oder der Name eines registrierten Symbols.

## Die vollständige Referenz

Die vollständige Funktionsliste wird als **`celua.txt`** im
Installationsordner mitgeliefert. **Help > Lua documentation** öffnet
sie. Diese Datei ist die maßgebliche Referenz; diese Seite bietet nur
einen Überblick.

Zurück zur [Startseite](Home.md).
