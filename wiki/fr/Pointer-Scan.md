# Pointer Scan

Les adresses que vous trouvez par scan changent en général à chaque
redémarrage du programme. Les données ont bougé, donc l'adresse de la
session précédente pointe maintenant sur n'importe quoi. Un
**pointeur** est une adresse qui stocke une autre adresse, et les
programmes gardent des pointeurs stables vers leurs objets
importants. Le scanner de pointeurs remonte depuis l'adresse que
vous avez trouvée jusqu'à un point de départ stable, généralement
dans le module principal du programme.

## L'idée en un paragraphe

Vos points de vie sont stockés à une adresse qui change à chaque
lancement. Mais quelque part, il y a un pointeur qui contient cette
adresse, et un autre pointeur qui contient l'adresse de ce pointeur,
et ainsi de suite, jusqu'à un emplacement fixe dans le fichier du
programme lui-même. Cette chaîne, écrite sous la forme
`game.exe+1234` plus une liste d'offsets, retombe sur la bonne
adresse à chaque lancement.

## Lancer un scan

1. Trouvez d'abord l'adresse de la manière habituelle, comme dans
   [Attach to Process](Attach-to-Process.md).
2. Faites un clic droit dessus et choisissez
   **Pointer scan for this address**.
3. Gardez les valeurs par défaut pour un premier essai. Un
   **max level** plus élevé trouve des chaînes plus longues, mais
   prend beaucoup plus de temps et renvoie bien plus de résultats.
4. Quand le scan se termine, redémarrez le programme cible, retrouvez
   la valeur à sa nouvelle adresse, et utilisez
   **Pointer scanner > Rescan memory** avec cette nouvelle adresse.
   Les chaînes qui pointent toujours au bon endroit restent ; les
   autres sont éliminées.
5. Refaites un rescan après un ou deux redémarrages de plus. Ce qui
   reste est en général une courte liste de chaînes fiables.
6. Double-cliquez sur un résultat pour l'ajouter à votre liste
   d'adresses comme entrée de type pointeur.

## Conseils

- Préférez les chaînes qui partent du module principal
  (`game.exe+...`) à celles qui partent d'allocations du heap ;
  celles qui partent du module survivent le mieux aux redémarrages.
- Les chaînes courtes avec de petits offsets sont en général plus
  fiables que les longues chaînes avec d'énormes offsets.
- Refaire un rescan sur une autre sauvegarde ou un autre niveau est
  un bon filtre supplémentaire.
- Si aucune chaîne ne survit, la valeur est peut-être atteinte par le
  code plutôt que par un pointeur stable. Un script
  [Auto Assembler](Auto-Assembler.md) qui s'accroche à l'instruction
  d'accès est alors la solution habituelle.

Retour à [Home](Home.md).
