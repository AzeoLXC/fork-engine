# An einen Prozess anhängen

Bevor du irgendetwas scannen kannst, muss Fork Engine zuerst das
Programm öffnen, das du untersuchen möchtest. Das nennt man Anhängen
(englisch: Attach).

## Einen Prozess öffnen

1. Starte zuerst das Zielprogramm und bringe es an die Stelle, an der
   der gewünschte Wert auf dem Bildschirm zu sehen ist.
2. Klicke in Fork Engine oben links auf die Schaltfläche mit dem
   Computersymbol oder gehe über **File > Open Process**.
3. Wähle dein Programm aus der Liste und klicke auf **Open**. War das
   Anhängen erfolgreich, erscheint der Prozessname oben im
   Hauptfenster.

Die Liste zeigt die laufenden Programme samt ihren Symbolen. Taucht
deines dort nicht auf, läuft es möglicherweise noch nicht oder es
läuft unter einem anderen Benutzerkonto beziehungsweise mit
Administratorrechten. Dann hilft es in der Regel, Fork Engine als
Administrator zu starten.

## Den richtigen Build wählen

Nimm den Build, der zum Zielprogramm passt:

- 64-Bit-Programm: **Fork Engine (x64)**
- 32-Bit-Programm: **Fork Engine (x86)**

Passt der Build nicht, lässt sich der Prozess möglicherweise gar
nicht öffnen, oder die Scans liefern keine Treffer, obwohl der Wert
eindeutig vorhanden ist.

## Dein erster Scan

1. Trage den Wert, den du im Programm siehst, in das Feld **Value**
   ein und klicke auf **First Scan**.
2. Gehe zurück in das Programm und ändere den Wert (nimm Schaden, gib
   Geld aus, sammle einen Gegenstand ein).
3. Trage den neuen Wert ein und klicke auf **Next Scan**. Wiederhole
   das, bis nur noch wenige Adressen übrig sind.
4. Doppelklicke auf eine Adresse, um sie in die Adressliste unten
   aufzunehmen. Dort kannst du sie einfrieren oder ihren Wert ändern.

Ist die genaue Zahl nicht sichtbar, helfen Scan-Typen wie
**Increased value** oder **Decreased value** weiter, ganz ohne die
Zahl zu kennen.

## Hinweise

- Manche Programme schützen sich davor, geöffnet zu werden. Fork
  Engine kann sich nicht an jeden Prozess anhängen, und das ist zu
  erwarten.
- Schließt du das Zielprogramm, endet die Sitzung. Gefundene
  Adressen können beim nächsten Start an anderer Stelle liegen. Auf
  der Seite [Pointer Scan](Pointer-Scan.md) steht, wie du Adressen
  findest, die auch nach einem Neustart gültig bleiben.

Zurück zur [Startseite](Home.md).
