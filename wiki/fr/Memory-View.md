# Memory View

Memory View, c'est l'endroit où vous regardez le code réel du
programme cible et sa mémoire brute. Ouvrez-la avec le bouton
**Memory View** dans la fenêtre principale, ou par un clic droit sur
une adresse puis **Browse this memory region**.

## Les deux zones

- **En haut : le désassembleur.** Il affiche le code machine du
  programme sous forme d'instructions en assembleur, avec les
  adresses à gauche. Vous pouvez naviguer dedans, aller directement à
  une adresse avec **Ctrl+G**, rechercher des instructions, et suivre
  les sauts et les appels.
- **En bas : la vue hexadécimale.** Les octets bruts de la mémoire,
  avec une colonne de texte à droite. Pratique pour vérifier les
  structures de données, les chaînes et les valeurs autour d'une
  adresse trouvée par scan.

## Ce que vous pouvez faire ici

- **Trouver ce qui écrit à une adresse.** Clic droit sur une adresse
  dans la fenêtre principale, puis
  **Find out what writes to this address**. Fork Engine pose un
  breakpoint et liste les instructions qui modifient la valeur. C'est
  l'étape habituelle avant un script
  [Auto Assembler](Auto-Assembler.md) qui s'accroche au code au lieu
  de simplement geler une valeur.
- **Trouver ce qui accède à une adresse.** Même idée, sauf que ça
  capte aussi les lectures, ce qui aide à comprendre comment une
  valeur est utilisée.
- **Poser des breakpoints** sur des instructions pour mettre le
  programme en pause à cet endroit et inspecter les registres et la
  pile.
- **Modifier les octets directement** dans la vue hexadécimale, pour
  des essais rapides. Enregistrez d'abord votre table : un mauvais
  octet peut faire planter la cible.

## Petit avertissement

Le debugger met le programme cible en pause. Les jeux en ligne et les
systèmes anti-cheat le remarquent, et un processus en pause peut
aussi déclencher des watchdogs. Gardez le débogage pour les
programmes hors ligne que vous avez le droit d'inspecter, comme
indiqué sur la page [Home](Home.md).

Si le désassemblage ressemble à du charabia, vous regardez sans doute
des données plutôt que du code, ou c'est la mauvaise build qui est
attachée. Jetez un œil à la [FAQ](FAQ.md).

Retour à [Home](Home.md).
