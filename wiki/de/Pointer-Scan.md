# Pointer Scan

Adressen, die du per Scan findest, stimmen in der Regel nicht mehr,
sobald das Programm neu startet. Die Daten liegen dann woanders, und
die Adresse von der letzten Sitzung zeigt nur noch auf Datenmüll. Ein
**Pointer** ist eine Adresse, die eine andere Adresse speichert, und
Programme selbst halten stabile Pointer auf ihre wichtigen Objekte.
Der Pointer-Scanner arbeitet sich von deiner gefundenen Adresse
rückwärts zu einem stabilen Startpunkt vor, normalerweise innerhalb
des Hauptmoduls des Programms.

## Die Idee dahinter

Dein Gesundheitswert liegt an irgendeiner Adresse, die bei jedem Start
eine andere ist. Aber irgendwo gibt es einen Pointer, der diese
Adresse hält, darüber wieder einen Pointer, und so weiter, bis du an
einer festen Stelle in der Programmdatei selbst landest. Diese Kette,
geschrieben als `game.exe+1234` plus eine Liste von Offsets, führt bei
jedem Start wieder an die richtige Stelle.

## Einen Scan ausführen

1. Such die Adresse zuerst ganz normal, wie unter
   [Attach to Process](Attach-to-Process.md) beschrieben.
2. Mach einen Rechtsklick darauf und wähle
   **Pointer scan for this address**.
3. Lass für den ersten Versuch einfach die Standardwerte stehen. Ein
   höheres **max level** findet längere Ketten, dauert aber deutlich
   länger und spuckt viel mehr Treffer aus.
4. Ist der Scan fertig, starte das Zielprogramm neu, such den Wert an
   seiner neuen Adresse und nutze
   **Pointer scanner > Rescan memory** mit dieser neuen Adresse.
   Ketten, die immer noch an der richtigen Stelle landen, bleiben
   übrig, der Rest fliegt raus.
5. Wiederhol das Ganze nach noch ein, zwei Neustarts. Was dann übrig
   bleibt, ist in der Regel eine kurze Liste verlässlicher Ketten.
6. Mit einem Doppelklick auf ein Ergebnis nimmst du es als
   Pointer-Eintrag in deine Adressliste auf.

## Tipps

- Ketten, die im Hauptmodul anfangen (`game.exe+...`), sind besser als
  solche, die irgendwo im Heap starten. Die modulbasierten überstehen
  Neustarts am zuverlässigsten.
- Kurze Ketten mit kleinen Offsets sind in der Regel verlässlicher als
  lange mit riesigen Offsets.
- Ein Rescan mit einem anderen Spielstand oder in einem anderen Level
  filtert zusätzlich gut aus.
- Überlebt keine einzige Kette, kommt das Programm vermutlich über
  Code an den Wert statt über einen stabilen Pointer. Dann ist ein
  [Auto-Assembler](Auto-Assembler.md)-Skript, das an der zugreifenden
  Anweisung ansetzt, der übliche Ausweg.

Zurück zu [Home](Home.md).
