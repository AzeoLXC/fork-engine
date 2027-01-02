# À propos de Fork Engine

Fork Engine est un scanner de mémoire, un débogueur et un
désassembleur pour Windows. Vous l'attachez à un programme en
cours d'exécution, vous cherchez des valeurs dans sa mémoire, puis
vous les surveillez, les gelez ou les modifiez. Au-delà du scan
simple, il inclut une [Memory View](Memory-View.md) complète avec
désassembleur et débogueur, des scripts
[Auto Assembler](Auto-Assembler.md) pour patcher du code, un
[scanner de pointeurs](Pointer-Scan.md) et le scripting [Lua](Lua.md)
pour l'automatisation et les trainers.

## D'où il vient

Fork Engine est basé sur le Cheat Engine de Dark Byte et de ses
contributeurs, et maintenu en tant que fork communautaire par
AzeoLXC. Le moteur, les formats de fichiers et l'API de scripting
viennent du projet d'origine ; cette version les garde
volontairement compatibles, donc les cheat tables `.CT`, les
trainers `.CETRAINER`, les scripts Lua et les plugins existants
continuent de fonctionner.

Ce que le fork change :

- Son propre nom, son logo et sa numérotation de version (à partir de
  0.0.1), pour ne pas se faire passer pour la version officielle.
- Un seul installeur qui contient à la fois les builds x64 et x86,
  avec le choix entre installation par utilisateur ou par machine et
  un désinstalleur classique.
- Pas de publicité, pas de microtransactions, pas de bouton de don.
  Fork Engine est un projet sans appel aux dons.
- Des liens d'aide qui pointent vers ce wiki et le
  [dépôt GitHub](https://github.com/AzeoLXC/fork-engine) plutôt que
  vers le site du projet d'origine.
- Des paramètres stockés séparément de Cheat Engine officiel, pour
  que les deux puissent coexister sur le même PC. Vos anciens réglages
  Cheat Engine ne sont pas repris automatiquement.

## Quelle build lancer ?

- **Fork Engine (x64)** pour les programmes 64 bits. La plupart des
  jeux et applications Windows modernes sont en 64 bits, c'est donc
  généralement celle qu'il vous faut.
- **Fork Engine (x86)** pour les programmes 32 bits, y compris les
  jeux plus anciens.

Fork Engine et le programme cible doivent être de la même
architecture. Si les scans ne donnent rien ou si le processus refuse
de s'ouvrir, vérifiez d'abord que vous avez lancé la bonne build.
Voir la [FAQ](FAQ.md) pour d'autres pistes.

Retour à [Home](Home.md).
