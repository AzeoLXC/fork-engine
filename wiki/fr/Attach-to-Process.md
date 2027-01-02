# Attach to Process

Avant de pouvoir scanner quoi que ce soit, Fork Engine doit ouvrir le
programme que vous voulez inspecter. C'est ce qu'on appelle
s'attacher à un processus.

## Ouvrir un processus

1. Lancez d'abord le programme cible, et mettez-le dans un état où la
   valeur qui vous intéresse est visible à l'écran.
2. Dans Fork Engine, cliquez sur le bouton en haut à gauche (l'icône
   d'ordinateur), ou passez par **File > Open Process**.
3. Choisissez votre programme dans la liste et cliquez sur **Open**.
   Le nom du processus s'affiche en haut de la fenêtre principale
   une fois le processus ouvert.

La liste affiche les programmes en cours d'exécution avec leurs
icônes. Si le vôtre n'y est pas, il n'est peut-être pas encore lancé,
ou il tourne sous un autre utilisateur ou avec des droits
d'administrateur. Dans ce cas, lancer Fork Engine avec les droits
d'administrateur règle généralement le problème.

## Choisir la bonne build

Utilisez la build qui correspond à la cible :

- Programme 64 bits : **Fork Engine (x64)**
- Programme 32 bits : **Fork Engine (x86)**

Avec la mauvaise build, le processus peut refuser de s'ouvrir, ou les
scans ne rien donner alors que la valeur est clairement là.

## Votre premier scan

1. Tapez la valeur que vous voyez dans le programme dans le champ
   **Value** et cliquez sur **First Scan**.
2. Retournez dans le programme et faites changer la valeur (encaissez
   des dégâts, dépensez de l'argent, ramassez un objet).
3. Entrez la nouvelle valeur et cliquez sur **Next Scan**. Répétez
   jusqu'à ce qu'il ne reste que quelques adresses.
4. Double-cliquez sur une adresse pour l'ajouter à la liste
   d'adresses en bas, où vous pourrez la geler ou la modifier.

Si la valeur exacte est cachée, des types de scan comme
**Increased value** ou **Decreased value** fonctionnent même sans
connaître cette valeur.

## Notes

- Certains programmes se protègent contre l'ouverture. Fork Engine ne
  peut pas s'attacher à tout, et c'est normal.
- Fermer le programme cible met fin à la session. Les adresses
  trouvées peuvent changer la prochaine fois ; la page
  [Pointer Scan](Pointer-Scan.md) explique comment en trouver qui
  tiennent dans le temps.

Retour à [Home](Home.md).
