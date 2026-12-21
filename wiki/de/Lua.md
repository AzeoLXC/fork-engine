# Lua

In Fork Engine steckt Lua: Damit können Tabellen und Trainer Scans
automatisieren, eigene Fenster bauen, auf Hotkeys reagieren und Dinge
ausrechnen, für die eine einfache Adressliste nicht reicht. Fragt dich
eine Tabelle beim Öffnen, ob sie ein Lua-Skript ausführen darf, geht
es genau um so ein Skript.

## Wo du Skripte findest

- **Table > Show Cheat Table Lua Script** öffnet das Skript, das in
  der aktuellen Tabelle gespeichert ist, zum Bearbeiten. Es läuft,
  sobald die Tabelle geladen wird (nach einer Rückfrage, sofern du die
  nicht abgeschaltet hast).
- **Memory View > Tools > Lua Engine** öffnet eine interaktive
  Konsole, in der du Dinge am angehängten Prozess ausprobieren kannst.
- [Auto-Assembler](Auto-Assembler.md)-Skripte können Lua auch über
  den Block `{$lua}` aufrufen.

## Hinweis zur Version

Fork Engine hat seine eigene Versionsnummerierung, beginnend bei
0.0.1. `getCEVersion()` gibt deshalb eine kleine Zahl zurück (zum
Beispiel `0.04` für Version 0.0.2) und nicht die 7.x-Werte der
offiziellen Cheat Engine. Skripte, die `getCEVersion()` gegen ein
7.x-Minimum prüfen, halten Fork Engine für zu alt. Schreibst du
Skripte für Fork Engine, prüf lieber, ob die benötigten Funktionen da
sind, statt eine Mindestversion zu verlangen. Oder erlaube den
0.0x-Bereich ausdrücklich.

Die Funktionsnamen bleiben aus Kompatibilitätsgründen unverändert:
`getCEVersion`, `getCheatEngineDir` und Co. behalten ihre
ursprünglichen Namen, damit bestehende Skripte weiter funktionieren.

## Häufige Funktionen

Ein kleiner Vorgeschmack auf die API:

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

Zum Lesen und Schreiben gibt es je nach Größe eigene Funktionen:
`readByte`, `readSmallInteger`, `readInteger`, `readQword`,
`readFloat`, `readDouble`, `readString` und die passenden
`write...`-Gegenstücke. Adressen können Zahlen sein oder Strings, die
der Symbol-Handler versteht, wie `"game.exe+1234"` oder der Name eines
registrierten Symbols.

## Die vollständige Referenz

Die komplette Funktionsliste liegt als **`celua.txt`** im
Installationsordner bei. **Help > Lua documentation** öffnet sie.
Diese Datei ist die eigentliche Referenz, diese Seite hier nur ein
grober Überblick.

Zurück zu [Home](Home.md).
