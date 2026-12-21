# Fork Engine

Fork Engine vous permet de fouiller dans la mémoire d'un programme
Windows en cours d'exécution, d'y trouver des valeurs comme les
points de vie, le score ou le nombre d'objets, puis de les surveiller
ou de les modifier pendant que le programme tourne. On s'en sert
surtout avec des jeux hors ligne, et c'est aussi un bon moyen de
comprendre comment les logiciels fonctionnent sous le capot.

Fork Engine est un fork communautaire de Cheat Engine, maintenu par
AzeoLXC, avec des builds Windows publiées sur la
[page Releases](https://github.com/AzeoLXC/fork-engine/releases). Il
n'a rien à voir avec la version officielle de Cheat Engine.

[English](README.md) | [简体中文](README_zh-CN.md) | [Español](README_es.md) | [Deutsch](README_de.md) | [日本語](README_ja.md) | [Français](README_fr.md) | [Português (Brasil)](README_pt-BR.md) | [Русский](README_ru.md) | [한국어](README_ko.md) | [Bahasa Indonesia](README_id.md)

> [!NOTE]
> À utiliser uniquement sur des logiciels que vous possédez ou que
> vous avez le droit d'inspecter, de préférence hors ligne. Modifier
> un jeu en ligne gâche la partie des autres joueurs, peut enfreindre
> les règles du jeu et vous faire bannir.

## Téléchargement

Récupérez la dernière build sur la page
[Releases](https://github.com/AzeoLXC/fork-engine/releases). Il n'y a
qu'un seul installeur, **`Fork-Engine_..._Setup.exe`**. Lancez-le et
choisissez une installation pour votre utilisateur uniquement ou pour
tous les utilisateurs du PC ; dans le premier cas, aucun droit
administrateur n'est nécessaire. Fork Engine apparaît ensuite dans le
menu Démarrer et se désinstalle depuis les Paramètres de Windows,
comme n'importe quelle autre application.

L'installeur contient les deux builds. Celle à lancer dépend du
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
Les outils de ce genre sont une cible de choix pour les faux
téléchargements, et un site douteux est le meilleur moyen de se
retrouver avec un truc que vous n'avez jamais demandé.

## Votre premier scan

Le principe de base, avec une valeur bien visible à l'écran :

1. Lancez le jeu ou le programme, et repérez une valeur que vous
   pouvez faire changer, comme votre score, vos points de vie ou
   votre nombre d'objets.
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

Si vous ne connaissez pas la valeur exacte, commencez par un scan en
valeur inconnue, puis affinez avec des scans « valeur augmentée » ou
« valeur diminuée » au fil des changements dans le programme.

## Qu'est-ce qu'il sait faire d'autre ?

Une fois les scans de base maîtrisés, il y a de quoi aller beaucoup
plus loin :

- Un debugger et un désassembleur pour suivre ce que fait un
  programme
- Le scripting Lua pour automatiser les scans et créer de petits
  outils
- Le scan de pointeurs, pour retrouver une adresse après le
  redémarrage du programme
- Un générateur de trainers pour regrouper vos modifications dans un
  fichier autonome

Rien de tout ça n'est nécessaire pour débuter. Les scans de base
suffisent pour la plupart des usages.

## Compatibilité

Nouveau nom, pas nouveau format. Les cheat tables (`.CT`), les
trainers (`.CETRAINER`), les scripts Lua et les plugins de Cheat
Engine continuent de fonctionner comme avant.

Seule exception : les paramètres. Fork Engine garde les siens sous
`HKEY_CURRENT_USER\Software\Fork Engine`, séparément d'une
installation officielle de Cheat Engine, donc vos réglages Cheat
Engine existants ne sont pas repris.

## Si quelque chose ne va pas

- **Le processus refuse de s'ouvrir :** vérifiez d'abord
  l'architecture. Si le programme cible tourne en administrateur, il
  faudra peut-être aussi lancer Fork Engine en administrateur.
  Certains programmes se protègent volontairement : n'essayez pas de
  contourner ça.
- **Aucun résultat, ou la liste se vide :** la valeur affichée est
  peut-être arrondie, stockée dans un autre type, ou modifiée par
  autre chose entre deux scans. Repartez d'un scan neuf et essayez un
  autre type de valeur.
- **L'adresse ne marche plus après un redémarrage :** c'est normal,
  les adresses changent à chaque lancement. C'est justement à ça que
  servent le scan de pointeurs et les cheat tables enregistrées.
- **Windows ou votre antivirus signale le téléchargement :** les
  outils qui inspectent la mémoire d'autres programmes font souvent
  réagir les logiciels de sécurité. Vérifiez que le fichier vient
  bien de la page Releases de ce dépôt, et ne désactivez pas votre
  protection juste pour lancer une copie venue d'ailleurs. Si une
  release d'ici est signalée, ouvrez une issue avec vos versions de
  Windows et d'antivirus pour qu'on puisse regarder.

## À propos de ce fork

Ce fork est maintenu par [AzeoLXC](https://github.com/AzeoLXC). Le
lien **Fork maintained by AzeoLXC** dans la fenêtre About de
l'application ouvre ce dépôt : pratique pour vérifier en un clic
s'il existe une build plus récente.

Un bug dans ce fork, une question sur une release ? Passez par
[GitHub Issues](https://github.com/AzeoLXC/fork-engine/issues).

Fork Engine est basé sur Cheat Engine, le projet upstream hébergé sur
[github.com/cheat-engine/cheat-engine](https://github.com/cheat-engine/cheat-engine).
Tout le mérite de l'outil d'origine revient à son auteur, Dark Byte,
et à ses contributeurs.
