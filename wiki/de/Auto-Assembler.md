# Auto Assembler

Mit dem Auto Assembler kannst du den Code des Zielprogramms patchen,
statt nur Werte einzufrieren. Ein Skript findet eine Anweisung,
ersetzt sie durch einen Sprung in deinen eigenen Code, führt dort
zusätzlichen Code aus und springt anschließend zurück. Gut
geschrieben übersteht ein solches Skript auch Neustarts und
Spiel-Updates, die eine einfache Adressliste unbrauchbar machen
würden.

## Aufbau eines Skripts

Jedes Skript hat einen Abschnitt `[ENABLE]`, der den Patch anwendet,
und einen Abschnitt `[DISABLE]`, der ihn wieder rückgängig macht:

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // dein Code hier, danach die ursprüngliche Anweisung
  sub [rbx+148], eax
  jmp return

inject:
  jmp newmem
  nop
return:
registersymbol(inject)

[DISABLE]
inject:
  db 29 83 48 01 00 00
unregistersymbol(inject)
dealloc(newmem)
```

Die wichtigsten Bausteine:

- `aobscanmodule` sucht innerhalb eines Moduls nach einem Byte-Muster
  (einer Bytefolge, englisch „array of bytes“). So findet das Skript
  die richtige Stelle, auch wenn sich die Adressen bei jedem Start
  ändern. Die Platzhalter `x` und `?` im Muster sorgen dafür, dass
  Bytes, die sich zwischen Versionen ändern, ignoriert werden.
- `alloc` reserviert Speicher in der Nähe des Injektionspunkts für
  deinen Code.
- `registersymbol` gibt dem Injektionspunkt einen Namen, damit der
  Abschnitt `[DISABLE]` und andere Skripte ihn wiederfinden.
- Der Abschnitt `[DISABLE]` muss die ursprünglichen Bytes exakt
  wiederherstellen. Ein Skript, das sich nicht sauber deaktivieren
  lässt, bringt das Zielprogramm früher oder später zum Absturz.

## So schreibst du eins

1. Suche zuerst die Anweisung: Nutze dafür
   **Find out what writes to this address** im Hauptfenster, wie auf
   der Seite [Memory View](Memory-View.md) beschrieben.
2. Wähle in der Memory View die Anweisung aus und gehe auf
   **Tools > Auto Assemble**. Über das Template-Menü erzeugst du dann
   ein Ausgangsskript (Code Injection, AOB Injection und andere).
3. Trage deinen Code ein und lasse die ursprüngliche Anweisung
   stehen, es sei denn, du möchtest ihre Wirkung bewusst entfernen.
4. Aktiviere und deaktiviere das Skript einige Male. Das
   Zielprogramm muss beides jedes Mal unbeschadet überstehen.

## Tipps

- Nimm lieber AOB-Scans statt fester Adressen; feste Adressen sind
  nach dem nächsten Spiel-Update ungültig.
- Halte das Muster so kurz wie möglich, aber so, dass es noch
  eindeutig ist. Der Assembler warnt dich, wenn ein Muster mehr als
  eine Stelle trifft.
- Mit `{$lua}`-Blöcken kannst du [Lua](Lua.md) direkt in ein Skript
  einbetten, praktisch für Vorbereitungen, die in Lua einfacher sind
  als in Assembler.

Zurück zur [Startseite](Home.md).
