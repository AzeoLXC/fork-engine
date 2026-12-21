# Tutorials

Fork Engine bringt die klassischen Tutorial-Programme mit: kleine
Übungsziele mit bekannten Werten, mit denen du den Scanner lernen
kannst, ohne dass dir gleich ein echtes Spiel dazwischenfunkt. Öffnen
kannst du sie über das Menü **Help**:

- **Fork Engine Tutorial** - das 32-Bit-Tutorial. Dafür brauchst du
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - das 64-Bit-Tutorial. Dafür
  brauchst du **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - ein paar kleine Spiele zum Üben,
  sobald die Grundlagen sitzen.

## Was du in den Schritten lernst

Das Tutorial geht die wichtigsten Techniken der Reihe nach durch:

1. Nach exakten Werten scannen und die Treffer eingrenzen.
2. Scans ohne bekannten Startwert (Wert gestiegen/gesunken), wenn die
   Zahl versteckt ist.
3. Float- und Double-Werte, etwa bei Gesundheitsbalken, hinter denen
   keine ganze Zahl steckt.
4. Herausfinden, was auf eine Adresse schreibt, und mit Code umgehen,
   der viele Objekte gleichzeitig anfasst.
5. Pointer: Werte, die bei jedem Start woanders liegen, und wie man
   sie trotzdem wiederfindet. Die Seite
   [Pointer Scan](Pointer-Scan.md) behandelt die automatisierte
   Version davon.
6. Code Injection mit dem [Auto Assembler](Auto-Assembler.md).
7. Datenstrukturen: von einer gefundenen Adresse zu den übrigen
   Feldern eines Objekts.

## So holst du am meisten raus

- Geh die Schritte beim ersten Mal in der vorgegebenen Reihenfolge
  durch, die späteren bauen auf den früheren auf.
- Findet ein Scan nichts, prüf zuerst den Build (das x86-Tutorial
  braucht die x86-Version) und lies dir dann den Schritt noch einmal
  in Ruhe durch. Die üblichen Stolperfallen stehen in der
  [FAQ](FAQ.md).
- Sobald ein Schritt klappt, mach ihn noch einmal mit einer anderen
  Methode. Lös zum Beispiel den Pointer-Schritt erst von Hand und dann
  mit dem Pointer-Scanner und vergleich beides.

Fühlt sich das Tutorial irgendwann langweilig an, bist du bereit für
ein echtes Offline-Spiel. Los geht es bei
[Attach to Process](Attach-to-Process.md).

Zurück zu [Home](Home.md).
