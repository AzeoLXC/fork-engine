<p align="center">
  <img src=".github/assets/readme-hero.png" alt="Fork Engine" width="100%">
</p>

Mit Fork Engine kannst du einem laufenden Windows-Programm unter die
Haube schauen: Du suchst Werte wie Lebenspunkte, der Punktestand oder
die Anzahl deiner Items und beobachtest oder änderst sie, während das
Programm läuft. Die meisten nutzen es für Offline-Spiele, es eignet
sich aber auch gut, um zu verstehen, wie Software im Inneren
funktioniert.

Fork Engine ist ein Community-Fork von Cheat Engine, gepflegt von
AzeoLXC. Die Windows-Builds gibt es auf der
[Releases-Seite](https://github.com/AzeoLXC/fork-engine/releases).
Das ist nicht die offizielle Cheat-Engine-Version.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> Nutze Fork Engine bitte nur mit Software, die dir gehört oder die
> du untersuchen darfst, am besten offline. Wenn du in Online-Spielen
> etwas änderst, geht das auf Kosten anderer Spieler, verstößt
> womöglich gegen die Spielregeln und kann dazu führen, dass dein
> Account gesperrt wird.

## Download

Hol dir den neuesten Build unter
[Releases](https://github.com/AzeoLXC/fork-engine/releases). Es gibt
zwei Varianten, und beide enthalten die x86- und die x64-Build:

- **`Fork-Engine_..._universal_Setup.exe`** ist die normale Wahl.
  Starte ihn und wähle, ob du nur für dein eigenes Benutzerkonto
  oder für alle Benutzer auf dem Rechner installieren willst. Für
  die Installation nur für dich brauchst du keine
  Administratorrechte. Fork Engine taucht danach im Startmenü auf
  und lässt sich wie jede andere App über die Windows-Einstellungen
  wieder deinstallieren. Der Updater in der App lädt diese Variante.
- **`Fork-Engine_..._portable.zip`** braucht keine Installation.
  Entpacke die Datei irgendwo und starte `forkengine-x86_64.exe`
  oder `forkengine-i386.exe` aus dem entpackten Ordner. Die
  Einstellungen landen trotzdem in der Registry unter
  `HKEY_CURRENT_USER\Software\Fork Engine`, portabel sind also nur
  die Dateien, nicht die Einstellungen.

Welche Variante du auch nimmst, sie enthält beide Builds. Welchen du startest, hängt von dem
Programm ab, das du untersuchen willst, nicht nur von deiner
Windows-Version:

- **Fork Engine (x64)** für 64-Bit-Programme. Die meisten modernen
  Windows-Spiele und Apps sind 64-Bit, also ist das in der Regel die
  richtige Wahl.
- **Fork Engine (x86)** für 32-Bit-Programme, also auch für ältere
  Spiele.

Fork Engine und das Zielprogramm müssen dieselbe Architektur haben.
Bleiben deine Scans leer oder lässt sich der Prozess gar nicht erst
öffnen, prüf zuerst, ob du den richtigen Build erwischt hast.

Lade Fork Engine nur von der Releases-Seite dieses Repositorys
herunter. Der Name solcher Tools wird gern für Fake-Downloads
missbraucht, und über irgendwelche Websites fängt man sich schnell
etwas ein, das man gar nicht haben wollte.

## Dein erster Scan

So läuft ein typischer erster Scan ab, am Beispiel eines Spielwerts,
den du auf dem Bildschirm sehen kannst:

1. Starte das Spiel oder Programm und merk dir einen Wert, den du
   ändern kannst, zum Beispiel deinen Punktestand, deine
   Lebenspunkte oder die Anzahl deiner Items.
2. Öffne Fork Engine und wähle über die Prozessauswahl das laufende
   Programm aus.
3. Trag den aktuellen Wert ins Scan-Feld ein und klick auf
   **First Scan**. Du bekommst in der Regel eine lange Liste
   möglicher Adressen. Das ist ganz normal.
4. Geh zurück ins Programm und ändere den Wert, zum Beispiel indem du
   ein Item verbrauchst oder Schaden einsteckst.
5. Trag den neuen Wert ein und klick auf **Next Scan**. Mit jedem
   Scan wird die Liste kürzer.
6. Wiederhol das, bis nur noch eine oder wenige Adressen übrig sind.
   Mit einem Doppelklick auf die Adresse nimmst du sie in deine Liste
   auf. Dort kannst du ihren Wert ändern oder das Häkchen daneben
   setzen, um ihn einzufrieren.

Kennst du den genauen Wert nicht, starte einen Scan ohne bekannten
Startwert und grenz die Treffer danach mit Scans nach gestiegenem
oder gesunkenem Wert ein, während sich die Zahl im Programm ändert.

## Was kann es noch?

Sobald einfache Scans sitzen, gibt es noch einiges mehr zu entdecken:

- Ein Debugger und Disassembler, um nachzuvollziehen, was ein
  Programm gerade tut
- Lua-Scripting, um Scans zu automatisieren und kleine Tools zu bauen
- Pointer-Scanning, damit du eine gefundene Adresse auch nach einem
  Neustart des Programms wiederfindest
- Ein Trainer-Maker, um deine Änderungen in eine eigenständige
  Trainer-Datei zu packen

Für den Anfang brauchst du nichts davon. Mit einfachen Scans kommst
du schon ziemlich weit, mehr brauchen die meisten gar nicht.

## Kompatibilität

Nur der Name ist neu, das Format bleibt gleich. Cheat-Tabellen
(`.CT`), Trainer (`.CETRAINER`), Lua-Skripte und Plugins von Cheat
Engine funktionieren weiter wie bisher.

Die einzige Ausnahme sind die Einstellungen: Fork Engine speichert
seine eigenen Einstellungen unter
`HKEY_CURRENT_USER\Software\Fork Engine`, getrennt von einer
offiziellen Cheat-Engine-Installation. Deine bestehenden
Cheat-Engine-Einstellungen werden also nicht übernommen.

Die CE-Share-Community-Funktion aus dem Upstream ist standardmäßig
deaktiviert: Beim ersten Start erscheint kein Einrichtungs-Popup, und
beim Start wird keine Serverliste abgerufen. Die zugehörigen Dateien
sind trotzdem enthalten, falls du die Funktion manuell aktivieren
möchtest. Benenne dafür `autorun/ceshare.lua.disabled` wieder in
`ceshare.lua` um und starte Fork Engine neu.

## Wenn etwas schiefgeht

- **Der Prozess lässt sich nicht öffnen:** Prüf zuerst, ob Fork
  Engine und das Zielprogramm dieselbe Architektur haben. Läuft das
  Zielprogramm als Administrator, muss Fork Engine eventuell auch als
  Administrator laufen. Manche Programme sind absichtlich dagegen
  geschützt. Versuch bitte nicht, das zu umgehen.
- **Keine Ergebnisse, oder die Liste wird leer:** Der Wert auf dem
  Bildschirm ist vielleicht gerundet, wird als anderer Typ
  gespeichert oder wurde zwischen den Scans von etwas anderem
  geändert. Starte den Scan von vorn und versuch es mit einem anderen
  Werttyp.
- **Die Adresse funktioniert nach einem Neustart nicht mehr:** Das ist
  normal. Die Daten liegen bei jedem Start woanders, genau dafür gibt
  es Pointer-Scanning und gespeicherte Cheat-Tabellen.
- **Windows oder dein Antivirenprogramm schlägt Alarm:** Tools, die
  den Speicher anderer Programme untersuchen, sehen für
  Sicherheitssoftware von Natur aus verdächtig aus. Prüf, ob die
  Datei wirklich von der Releases-Seite dieses Repositorys stammt,
  und schalte deinen Schutz bitte nicht aus, nur um eine Kopie von
  woanders zu starten. Wird ein Release von hier gemeldet, erstelle
  ein Issue und gib deine Windows- und Antiviren-Version an, damit
  sich das jemand ansehen kann.

## Aus dem Quellcode gebaut

Fork Engine ist auf einen eigenständigen, überprüfbaren Build
ausgelegt. Die App, Lua, der VEH-Debugger, Speedhack, die Tutorials,
der Launcher, die TCC-Bibliotheken, der Java-Agent und die
Direct3D-Hooks werden in der CI aus dem Quellcode in diesem
Repository gebaut. SQLite, LuaFileSystem, libipt und libmikmod sind
unter `third_party/` eingebunden, jeweils mit ihrer Upstream-Lizenz.
Auch die Standalone-Trainer-Stubs werden in der CI aus dem
Quellcode gebaut. Als vorgefertigte Binärdateien bleiben nur
Microsofts `dbghelp.dll`/`symsrv.dll` übrig.

Alle Komponenten von Drittanbietern sind mit ihrem jeweiligen
Eigentümer und ihrer Lizenz in [THIRD_PARTY.md](THIRD_PARTY.md)
aufgeführt. Den Release-Installern liegt eine `SHA256SUMS.txt` bei,
mit der du Downloads überprüfen kannst.

## Über diesen Fork

Dieser Fork wird von [AzeoLXC](https://github.com/AzeoLXC) gepflegt.
Der Link **Fork maintained by AzeoLXC** im About-Fenster der App
öffnet dieses Repository, so bist du mit einem Klick bei den neueren
Builds.

Hast du einen Fehler in diesem Fork gefunden oder eine Frage zu einem
Release? Dafür gibt es die
[GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

Fork Engine basiert auf Cheat Engine, dem Upstream-Projekt unter
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Der Dank für das ursprüngliche Tool gebührt seinem Autor Dark Byte
und allen Mitwirkenden.

Eine Übersicht aller Komponenten von Drittanbietern mit ihren
Eigentümern und Lizenzen findest du in
[THIRD_PARTY.md](THIRD_PARTY.md).
