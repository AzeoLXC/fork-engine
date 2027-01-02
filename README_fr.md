<p align="center">
  <img src=".github/assets/readme-hero.png" alt="Fork Engine" width="100%">
</p>

Fork Engine vous permet de fouiller dans la mémoire d'un programme
Windows en cours d'exécution, d'y trouver des valeurs comme les
points de vie, le score ou le nombre d'objets, puis de les surveiller
ou de les modifier pendant que le programme tourne. Il est surtout
utilisé avec des jeux hors ligne, et c'est aussi un bon moyen de
comprendre comment les logiciels fonctionnent sous le capot.

Fork Engine est un fork communautaire de Cheat Engine, maintenu par
AzeoLXC, avec des builds Windows publiées sur la
[page Releases](https://github.com/AzeoLXC/fork-engine/releases). Il
est distinct de la version officielle de Cheat Engine.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> À utiliser uniquement sur des logiciels que vous possédez ou que
> vous avez le droit d'inspecter, de préférence hors ligne. Modifier
> un jeu en ligne gâche la partie des autres joueurs, peut enfreindre
> les règles du jeu et vous faire bannir.

## Téléchargement

Récupérez la dernière build sur la page
[Releases](https://github.com/AzeoLXC/fork-engine/releases). Il y a
deux variantes, et les deux contiennent les builds x86 et x64 :

- **`Fork-Engine_..._universal_Setup.exe`** est le choix normal.
  Lancez-le et choisissez une installation pour votre compte
  utilisateur uniquement ou pour tous les comptes du PC ; dans le
  premier cas, les droits d'administrateur ne sont pas nécessaires.
  Fork Engine apparaît ensuite dans le menu Démarrer et se
  désinstalle depuis les Paramètres de Windows, comme n'importe
  quelle autre application. C'est celle que télécharge la mise à
  jour intégrée.
- **`Fork-Engine_..._portable.zip`** ne demande aucune installation.
  Décompressez-la où vous voulez et lancez `forkengine-x86_64.exe`
  ou `forkengine-i386.exe` depuis le dossier extrait. Les réglages
  restent stockés dans le registre, sous
  `HKEY_CURRENT_USER\Software\Fork Engine` : portable pour les
  fichiers, pas pour les réglages.

Quelle que soit la variante choisie, elle contient les deux builds. Celle à lancer dépend du
programme que vous voulez inspecter, pas seulement de votre version
de Windows :

- **Fork Engine (x64)** pour les programmes 64 bits. La plupart des
  jeux et applications Windows modernes sont en 64 bits, c'est donc
  généralement celle qu'il vous faut.
- **Fork Engine (x86)** pour les programmes 32 bits, y compris les
  jeux plus anciens.

Fork Engine et le programme cible doivent être de la même
architecture. Si les scans ne donnent rien ou si le processus refuse
de s'ouvrir, vérifiez d'abord que vous avez lancé la bonne version.

Ne téléchargez Fork Engine que depuis la page Releases de ce dépôt.
Le nom d'outils comme celui-ci est souvent repris pour de faux
téléchargements, et passer par un site quelconque est le meilleur
moyen de se retrouver avec quelque chose que vous n'aviez pas
demandé.

## Votre premier scan

Le principe de base, avec une valeur bien visible à l'écran :

1. Lancez le jeu ou le programme, et repérez une valeur que vous
   pouvez faire changer, comme votre score, vos points de vie ou le
   nombre de vos objets.
2. Ouvrez Fork Engine et choisissez le programme en cours d'exécution
   avec le sélecteur de processus.
3. Tapez la valeur actuelle dans le champ de scan et cliquez sur
   **First Scan**. Vous obtiendrez en général une longue liste
   d'adresses possibles. C'est normal.
4. Retournez dans le programme et faites changer la valeur, par
   exemple en dépensant un objet ou en encaissant des dégâts.
5. Tapez la nouvelle valeur et cliquez sur **Next Scan**. La liste se
   réduit à chaque passage.
6. Répétez jusqu'à ce qu'il ne reste qu'une ou quelques adresses.
   Double-cliquez sur l'adresse pour l'ajouter à votre liste, puis
   modifiez sa valeur ou cochez la case pour la geler.

Si vous ne connaissez pas la valeur exacte, commencez par un scan
« valeur initiale inconnue », puis affinez avec des scans « valeur
augmentée » ou « valeur diminuée » au fil des changements dans le
programme.

## Qu'est-ce qu'il sait faire d'autre ?

Une fois les scans de base maîtrisés, il y a de quoi aller beaucoup
plus loin :

- Un débogueur et un désassembleur pour suivre ce que fait un
  programme
- Le scripting Lua pour automatiser les scans et créer de petits
  outils
- Le scan de pointeurs, pour retrouver une adresse après le
  redémarrage du programme
- Un générateur de trainers pour regrouper vos modifications dans un
  fichier autonome

Rien de tout cela n'est nécessaire pour débuter. Les scans de base
suffisent pour la plupart des usages.

## Compatibilité

Nouveau nom, pas nouveau format. Les cheat tables (`.CT`), les
trainers (`.CETRAINER`), les scripts Lua et les plugins de Cheat
Engine continuent de fonctionner comme avant.

Seule exception : les paramètres. Fork Engine conserve les siens
sous `HKEY_CURRENT_USER\Software\Fork Engine`, dans un emplacement
distinct de celui d'une installation officielle de Cheat Engine ;
vos réglages Cheat Engine existants ne sont donc pas repris.

La fonction communautaire CE Share, héritée du projet d'origine,
est désactivée par défaut : aucune fenêtre de configuration ne
s'affiche au premier lancement et aucune liste de serveurs n'est
récupérée au démarrage. Ses fichiers sont tout de même inclus pour
qui souhaite l'activer manuellement. Renommez
`autorun/ceshare.lua.disabled` en `ceshare.lua`, puis redémarrez
Fork Engine pour l'activer.

## Si quelque chose ne va pas

- **Le processus refuse de s'ouvrir :** vérifiez d'abord
  l'architecture. Si le programme cible tourne en administrateur, il
  faudra peut-être aussi lancer Fork Engine en administrateur.
  Certains programmes se protègent volontairement : n'essayez pas de
  contourner cette protection.
- **Aucun résultat, ou la liste se vide :** la valeur affichée est
  peut-être arrondie, stockée sous un autre type, ou modifiée par
  autre chose entre deux scans. Repartez d'un scan neuf et essayez un
  autre type de valeur.
- **L'adresse ne fonctionne plus après un redémarrage :** c'est
  normal, les adresses changent à chaque lancement. C'est
  précisément à cela que servent le scan de pointeurs et les cheat
  tables enregistrées.
- **Windows ou votre antivirus signale le téléchargement :** les
  outils qui inspectent la mémoire d'autres programmes font souvent
  réagir les logiciels de sécurité. Vérifiez que le fichier vient
  bien de la page Releases de ce dépôt, et ne désactivez pas votre
  protection juste pour lancer une copie venue d'ailleurs. Si une
  release provenant de ce dépôt est signalée, ouvrez une issue en
  indiquant vos versions de Windows et de votre antivirus afin que
  le problème puisse être examiné.

## Construit à partir des sources

Fork Engine est conçu pour être autonome et vérifiable.
L'application, Lua, le débogueur VEH, speedhack, les tutoriels, le
lanceur, les bibliothèques TCC, l'agent Java et les hooks Direct3D
sont compilés en CI à partir des sources de ce dépôt. SQLite,
LuaFileSystem, libipt et libmikmod sont intégrés sous
`third_party/` avec leurs licences d'origine. Les seuls binaires
précompilés restants sont `dbghelp.dll` et `symsrv.dll` de
Microsoft. Les stubs de trainer autonome sont eux aussi compilés
en CI depuis les sources.

Chaque composant tiers, son propriétaire et sa licence sont
répertoriés dans [THIRD_PARTY.md](THIRD_PARTY.md). Les installeurs
publiés sont accompagnés d'un fichier `SHA256SUMS.txt` permettant
de vérifier les téléchargements.

## À propos de ce fork

Ce fork est maintenu par [AzeoLXC](https://github.com/AzeoLXC). Le
lien **Fork maintained by AzeoLXC** dans la fenêtre About de
l'application ouvre ce dépôt : pratique pour vérifier en un clic
s'il existe une build plus récente.

Un bug dans ce fork, une question sur une release ? Passez par
[GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

Fork Engine est basé sur Cheat Engine, le projet d'origine,
hébergé sur
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Tout le mérite de l'outil d'origine revient à son auteur, Dark Byte,
et à ses contributeurs.

Les composants tiers, leurs propriétaires et leurs licences sont
répertoriés dans [THIRD_PARTY.md](THIRD_PARTY.md).
