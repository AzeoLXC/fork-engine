# Lua

Fork Engine intègre Lua : les tables et les trainers peuvent donc
automatiser les scans, créer des fenêtres personnalisées, réagir aux
raccourcis clavier et faire des calculs qu'une simple liste
d'adresses ne permet pas. Si une table demande d'exécuter un script
Lua quand vous l'ouvrez, cette page concerne ce script.

## Où se trouvent les scripts

- **Table > Show Cheat Table Lua Script** permet d'éditer le script
  enregistré dans la table actuelle. Il s'exécute au chargement de la
  table, après vous avoir demandé confirmation, sauf si vous avez
  désactivé cette demande.
- **Memory View > Tools > Lua Engine** ouvre une console interactive
  pour faire des essais sur le processus attaché.
- Les scripts [Auto Assembler](Auto-Assembler.md) peuvent aussi
  appeler Lua avec le bloc `{$lua}`.

## Remarque sur la version

Fork Engine a sa propre numérotation de version, à partir de 0.0.1.
`getCEVersion()` renvoie donc un petit nombre (par exemple `0.04`
pour la version 0.0.2), et non les valeurs 7.x du Cheat Engine
officiel. Les scripts qui comparent `getCEVersion()` à un minimum de
7.x croiront que Fork Engine est trop vieux. Si vous écrivez des
scripts pour Fork Engine, vérifiez la présence des fonctionnalités
dont vous avez besoin plutôt qu'un numéro de version minimum, ou
acceptez explicitement la plage 0.0x.

Les noms de fonctions sont inchangés pour la compatibilité :
`getCEVersion`, `getCheatEngineDir` et les autres fonctions du même
type gardent les noms qu'elles avaient dans le projet d'origine,
pour que les scripts existants continuent de fonctionner.

## Fonctions courantes

Un petit aperçu de l'API :

```lua
local hp = readInteger("game.exe+1234")   -- read a 4-byte value
writeInteger("game.exe+1234", 999)        -- write it back
print(getCEVersion())                     -- Fork Engine version
local list = getAddressList()             -- the address list
local rec = list.getMemoryRecordByDescription("Health")
rec.Active = true                         -- freeze that entry
```

La lecture et l'écriture existent en plusieurs tailles : `readByte`,
`readSmallInteger`, `readInteger`, `readQword`, `readFloat`,
`readDouble`, `readString`, et les versions `write...`
correspondantes. Les adresses peuvent être des nombres ou des chaînes
que le gestionnaire de symboles comprend, comme `"game.exe+1234"` ou
un nom de symbole enregistré.

## La référence complète

La liste complète des fonctions est livrée avec Fork Engine sous le
nom **`celua.txt`** dans le dossier d'installation.
**Help > Lua documentation** l'ouvre. C'est ce fichier qui fait foi ;
cette page n'est qu'un aperçu.

Retour à [Home](Home.md).
