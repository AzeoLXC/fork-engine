# Tutorials

Fork Engine wird mit den klassischen Tutorial-Programmen
ausgeliefert: kleinen Übungszielen mit bekannten Werten, an denen du
den Scanner kennenlernen kannst, ohne dass ein echtes Spiel im Weg
steht. Du öffnest sie über das Menü **Help**:

- **Fork Engine Tutorial** - das 32-Bit-Tutorial. Verwende dafür
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - das 64-Bit-Tutorial. Verwende
  dafür **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - ein paar kleine Spiele zum Üben,
  sobald dir die Grundlagen leichtfallen.

## Was du in den Schritten lernst

Das Tutorial geht die wichtigsten Techniken der Reihe nach durch:

1. Scans nach exakten Werten und das Eingrenzen der Treffer.
2. Scans mit unbekanntem Anfangswert (gestiegen/gesunken) für
   versteckte Zahlen.
3. Float- und Double-Werte, etwa Lebensbalken, die keine ganzen
   Zahlen sind.
4. Herausfinden, was auf eine Adresse schreibt, und der Umgang mit
   Code, der viele Objekte gleichzeitig betrifft.
5. Pointer: Werte, die bei jedem Start an anderer Stelle liegen, und
   wie man sie trotzdem wiederfindet. Die Seite
   [Pointer Scan](Pointer-Scan.md) behandelt die automatisierte
   Version davon.
6. Code Injection mit dem [Auto Assembler](Auto-Assembler.md).
7. Datenstrukturen, bei denen eine gefundene Adresse zu den übrigen
   Feldern eines Objekts führt.

## So holst du am meisten heraus

- Gehe die Schritte beim ersten Mal in der vorgegebenen Reihenfolge
  durch; die späteren setzen die früheren voraus.
- Findet ein Scan nichts, prüfe zuerst, ob der Build passt
  (x86-Tutorial mit x86-Fork-Engine), und lies den Schritt dann noch
  einmal. Die üblichen Fallstricke stehen in der [FAQ](FAQ.md).
- Sobald ein Schritt funktioniert, wiederhole ihn mit einer anderen
  Methode. Löse zum Beispiel den Pointer-Schritt zuerst von Hand und
  dann mit dem Pointer-Scanner und vergleiche beide Vorgehensweisen.

Wird dir das Tutorial langweilig, bist du bereit für ein echtes
Offline-Spiel. Beginne mit
[An einen Prozess anhängen](Attach-to-Process.md).

Zurück zur [Startseite](Home.md).
