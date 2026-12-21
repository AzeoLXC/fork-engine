# Attach to Process

Bevor du irgendetwas scannen kannst, muss Fork Engine das Programm
öffnen, das du untersuchen willst. Das nennt man „Attach“.

## Einen Prozess öffnen

1. Starte zuerst das Zielprogramm und bring es zu der Stelle, an der
   der Wert, der dich interessiert, auf dem Bildschirm sichtbar ist.
2. Klick in Fork Engine auf den Button mit dem Computersymbol oben
   links oder geh über **File > Open Process**.
3. Wähle dein Programm aus der Liste und klick auf **Open**. Hat das
   Anhängen geklappt, erscheint der Prozessname oben im Hauptfenster.

Die Liste zeigt die laufenden Programme samt ihren Symbolen. Ist deins
nicht dabei, läuft es vielleicht noch gar nicht, oder es läuft unter
einem anderen Benutzerkonto beziehungsweise mit
Administratorrechten. In dem Fall hilft es in der Regel, Fork Engine
als Administrator zu starten.

## Den richtigen Build wählen

Nimm den Build, der zum Zielprogramm passt:

- 64-Bit-Programm: **Fork Engine (x64)**
- 32-Bit-Programm: **Fork Engine (x86)**

Mit dem falschen Build lässt sich der Prozess unter Umständen gar
nicht öffnen, oder die Scans bleiben leer, obwohl der Wert
offensichtlich da ist.

## Dein erster Scan

1. Trag den Wert, den du im Programm siehst, ins **Value**-Feld ein
   und klick auf **First Scan**.
2. Geh zurück ins Programm und ändere den Wert (nimm Schaden, gib Geld
   aus, sammle ein Item auf).
3. Trag den neuen Wert ein und klick auf **Next Scan**. Wiederhol
   das, bis nur noch wenige Adressen übrig sind.
4. Mit einem Doppelklick auf eine Adresse nimmst du sie in die
   Adressliste unten auf. Dort kannst du sie einfrieren oder ihren
   Wert ändern.

Wird die genaue Zahl gar nicht angezeigt, helfen dir Scan-Typen wie
**Increased value** oder **Decreased value** weiter. Dafür musst du
die Zahl nicht kennen.

## Hinweise

- Manche Programme sind dagegen geschützt, geöffnet zu werden. Fork
  Engine kann sich nicht an alles anhängen, das ist normal.
- Sobald du das Zielprogramm schließt, ist die Sitzung vorbei.
  Gefundene Adressen können beim nächsten Mal woanders liegen. Auf
  der Seite [Pointer Scan](Pointer-Scan.md) steht, wie du Adressen
  findest, die auch nach einem Neustart noch stimmen.

Zurück zu [Home](Home.md).
