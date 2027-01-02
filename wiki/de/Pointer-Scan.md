# Pointer Scan

Per Scan gefundene Adressen ändern sich in der Regel bei jedem
Neustart des Programms. Die Daten liegen dann an anderer Stelle, und
die Adresse aus der letzten Sitzung zeigt auf bedeutungslose Daten.
Ein **Pointer** ist eine Adresse, an der eine andere Adresse
gespeichert ist, und Programme halten stabile Pointer auf ihre
wichtigen Objekte. Der Pointer-Scanner arbeitet sich von deiner
gefundenen Adresse rückwärts zu einem stabilen Ausgangspunkt vor, in
der Regel innerhalb des Hauptmoduls des Programms.

## Die Idee dahinter

Der Wert deiner Lebenspunkte liegt an einer Adresse, die sich bei
jedem Start ändert. Irgendwo gibt es jedoch einen Pointer, der diese
Adresse enthält, einen weiteren Pointer auf dessen Adresse und so
weiter, bis du eine feste Stelle in der Programmdatei selbst
erreichst. Diese Kette, geschrieben als `game.exe+1234` plus einer
Liste von Offsets, führt bei jedem Start wieder an die richtige
Stelle.

## Einen Scan ausführen

1. Suche die Adresse zuerst auf dem üblichen Weg, wie unter
   [An einen Prozess anhängen](Attach-to-Process.md) beschrieben.
2. Klicke mit der rechten Maustaste darauf und wähle
   **Pointer scan for this address**.
3. Lasse für den ersten Versuch die Standardwerte unverändert. Ein
   höheres **max level** findet längere Ketten, dauert aber deutlich
   länger und liefert weit mehr Treffer.
4. Ist der Scan abgeschlossen, starte das Zielprogramm neu, suche den
   Wert an seiner neuen Adresse und führe
   **Pointer scanner > Rescan memory** mit dieser neuen Adresse aus.
   Ketten, die weiterhin an die richtige Stelle führen, bleiben
   übrig, die übrigen werden verworfen.
5. Wiederhole den Rescan nach ein oder zwei weiteren Neustarts. Übrig
   bleibt in der Regel eine kurze Liste verlässlicher Ketten.
6. Doppelklicke auf ein Ergebnis, um es als Pointer-Eintrag in deine
   Adressliste aufzunehmen.

## Tipps

- Bevorzuge Ketten, die im Hauptmodul beginnen (`game.exe+...`),
  gegenüber Ketten aus Heap-Allokationen; modulbasierte Ketten
  überstehen Neustarts am zuverlässigsten.
- Kürzere Ketten mit kleinen Offsets sind in der Regel verlässlicher
  als lange Ketten mit sehr großen Offsets.
- Ein Rescan mit einem anderen Spielstand oder in einem anderen Level
  ist ein guter zusätzlicher Filter.
- Überlebt keine Kette, wird der Wert vermutlich über Code erreicht
  statt über einen stabilen Pointer. Dann ist ein
  [Auto Assembler](Auto-Assembler.md)-Skript, das an der zugreifenden
  Anweisung ansetzt, die übliche Alternative.

Zurück zur [Startseite](Home.md).
