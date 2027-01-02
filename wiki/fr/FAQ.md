# FAQ

## Fork Engine est-il la même chose que Cheat Engine ?

C'est un fork : basé sur le Cheat Engine de Dark Byte et de ses
contributeurs, maintenu séparément par AzeoLXC, avec son propre nom,
son logo, son installeur et sa numérotation de version. Les tables,
trainers, scripts Lua et plugins restent compatibles. Voir
[About](About.md) pour les différences.

## Fork Engine est-il payant ? Où est le bouton de don ?

Il n'y en a pas. Fork Engine est un projet sans appel aux dons : pas
de Patreon, pas de publicité, pas de microtransactions. Si une page
de téléchargement vous demande de l'argent, ce n'est pas nous.
Récupérez-le depuis la
[page GitHub Releases](https://github.com/AzeoLXC/fork-engine/releases).

## Mon antivirus signale l'installeur. Il est infecté ?

Les scanners de mémoire et les débogueurs ont tout pour paraître
suspects aux yeux d'un antivirus : ils ouvrent d'autres processus et
modifient leur mémoire. Cela déclenche des détections génériques,
même pour des versions sans aucun problème. Ne téléchargez que
depuis la page Releases officielle ci-dessus, et comparez
l'empreinte du fichier à celle du `SHA256SUMS.txt` publié si vous
voulez vous en assurer. Le fichier `SECURITY.md` du dépôt explique les étapes de vérification.

## Les scans ne trouvent rien. Qu'est-ce qui ne va pas ?

Les causes habituelles, dans l'ordre :

1. **Mauvaise build.** Une cible 64 bits demande
   **Fork Engine (x64)**, une cible 32 bits demande
   **Fork Engine (x86)**.
2. **Mauvais type de valeur.** Des points de vie affichés sous forme
   de barre peuvent être un float, et non un entier 4 octets. Essayez
   le type **All**, ou faites un scan en valeur augmentée/diminuée
   plutôt qu'en valeur exacte.
3. **Le nombre affiché est arrondi.** Une barre qui affiche 100 peut
   stocker 99,6. Les recherches de type float, avec l'option
   d'affichage arrondi, aident dans ce cas.
4. **Le processus est protégé.** Certains programmes, surtout les
   jeux en ligne avec anti-cheat, bloquent complètement l'ouverture.

## L'adresse fonctionnait hier et est fausse aujourd'hui.

C'est normal : les données ont bougé. Utilisez le
[Pointer Scan](Pointer-Scan.md) pour trouver une chaîne qui survit
aux redémarrages, ou un script [Auto Assembler](Auto-Assembler.md)
qui intercepte le code à la place.

## Une table dit qu'elle a besoin de Cheat Engine 7.x et refuse de se lancer.

Les versions de Fork Engine commencent à 0.0.1, donc
`getCEVersion()` renvoie un petit nombre comme `0.04`. Les scripts
avec une vérification de version 7.x stricte interprètent ce
numéro comme « trop vieux ». Les fonctionnalités sont là ; le
problème, c'est la vérification. Voir la page [Lua](Lua.md) pour
les détails et les solutions de contournement.

## Où sont passés mes réglages Cheat Engine ?

Fork Engine garde ses paramètres séparément du Cheat Engine officiel,
pour que les deux puissent coexister. Les anciens réglages ne sont
pas importés automatiquement ; réglez vos préférences une fois dans
Fork Engine, elles seront conservées.

## Où est passé CE Share ?

Il est désactivé par défaut. Fork Engine n'affiche pas l'écran de
configuration communautaire du projet d'origine au premier lancement
et ne récupère pas la liste des serveurs de cheatengine.org au
démarrage. Les fichiers de CE Share sont toujours fournis :
renommez `autorun/ceshare.lua.disabled` en `ceshare.lua`, puis
redémarrez Fork Engine pour l'activer manuellement.

## Où signaler un bug ou demander de l'aide ?

Ouvrez un ticket sur le
[dépôt GitHub](https://github.com/AzeoLXC/fork-engine). Indiquez votre
version de Fork Engine, si vous avez utilisé la build x64 ou x86, et
ce que vous faisiez quand le problème est survenu. Les captures
d'écran sont très utiles.

Retour à [Home](Home.md).
