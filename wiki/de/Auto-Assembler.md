# Auto Assembler

Mit dem Auto Assembler kannst du den Code des Zielprogramms patchen,
statt nur Werte einzufrieren. Ein Skript findet eine Anweisung,
ersetzt sie durch einen Sprung zu deinem eigenen Code, führt dort
deinen Code aus und springt danach zurück. Sauber geschrieben
übersteht so ein Skript auch Neustarts und Spiel-Updates, bei denen
eine einfache Adressliste längst nicht mehr stimmen würde.

## Aufbau eines Skripts

Jedes Skript hat einen Abschnitt `[ENABLE]`, der den Patch anwendet,
und einen Abschnitt `[DISABLE]`, der ihn wieder rückgängig macht:

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // your code here, then the original instruction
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
  (einem „array of bytes“). So findet das Skript die richtige Stelle,
  auch wenn die Adressen bei jedem Start woanders liegen. Mit den
  Platzhaltern `x` und `?` im Muster kannst du Bytes auslassen, die
  sich zwischen Versionen ändern.
- `alloc` reserviert in der Nähe des Injektionspunkts Speicher für
  deinen Code.
- `registersymbol` gibt dem Injektionspunkt einen Namen, damit der
  Abschnitt `[DISABLE]` und andere Skripte ihn wiederfinden.
- Der Disable-Abschnitt muss die ursprünglichen Bytes exakt
  wiederherstellen. Ein Skript, das sich nicht sauber abschalten
  lässt, bringt das Zielprogramm früher oder später zum Absturz.

## So schreibst du eins

1. Such zuerst die Anweisung: Nutze dafür
   **Find out what writes to this address** im Hauptfenster, wie unter
   [Memory View](Memory-View.md) beschrieben.
2. Wähle in der Memory View die Anweisung aus und geh auf
   **Tools > Auto Assemble**. Über das Template-Menü erzeugst du dann
   ein Startskript (Code Injection, AOB Injection und andere).
3. Trag deinen Code ein und lass die ursprüngliche Anweisung drin, es
   sei denn, du willst ihre Wirkung gezielt loswerden.
4. Schalte das Skript ein paar Mal ein und wieder aus. Das
   Zielprogramm muss beides jedes Mal überstehen.

## Tipps

- Nimm lieber AOB-Scans statt fester Adressen. Feste Adressen stimmen
  nach dem nächsten Spiel-Update nicht mehr.
- Halt das Muster so kurz wie möglich, aber noch eindeutig. Der
  Assembler warnt dich, wenn ein Muster mehr als einmal trifft.
- Mit `{$lua}`-Blöcken kannst du [Lua](Lua.md) direkt ins Skript
  einbauen. Praktisch für alles, was in Lua einfacher geht als in
  Assembler.

Zurück zu [Home](Home.md).
