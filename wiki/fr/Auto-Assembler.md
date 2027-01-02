# Auto Assembler

L'Auto Assembler vous permet de patcher le code du programme cible au
lieu de simplement geler des valeurs. Un script trouve une
instruction, la remplace par un saut vers votre propre code,
exécute du code supplémentaire à cet endroit, puis revient au code
d'origine. Bien écrit, un seul script
continue de fonctionner après les redémarrages et les
mises à jour du jeu qui casseraient une simple liste d'adresses.

## Structure d'un script

Chaque script a une section `[ENABLE]` qui applique le patch et une
section `[DISABLE]` qui l'annule :

```
[ENABLE]
aobscanmodule(inject, game.exe, 29 83 48 01 00 00)
alloc(newmem, 1024, inject)
label(return)

newmem:
  // your code here, then the original instruction
  sub [rbx+148], eax
  jmp return

inject:
  jmp newmem
  nop
return:
registersymbol(inject)

[DISABLE]
inject:
  db 29 83 48 01 00 00
unregistersymbol(inject)
dealloc(newmem)
```

Les éléments importants :

- `aobscanmodule` recherche un motif d'octets (un tableau d'octets)
  dans un module, pour que le script retrouve le bon endroit même
  quand les adresses changent d'un lancement à l'autre. Les
  jokers `x` et `?` dans le motif permettent d'ignorer les octets qui
  changent entre versions.
- `alloc` réserve de la mémoire près du point d'injection pour votre
  code.
- `registersymbol` donne un nom au point d'injection pour que la
  section `[DISABLE]` et les autres scripts puissent le retrouver.
- La section de désactivation doit restaurer exactement les octets
  d'origine. Un script qui ne se désactive pas proprement finira par
  faire planter la cible, tôt ou tard.

## En écrire un

1. Trouvez d'abord l'instruction : utilisez
   **Find out what writes to this address** depuis la fenêtre
   principale, comme expliqué dans [Memory View](Memory-View.md).
2. Dans Memory View, sélectionnez l'instruction et passez par
   **Tools > Auto Assemble**, puis par le menu des modèles pour
   générer un script de départ (injection de code, injection AOB, et
   autres).
3. Écrivez votre code, en gardant l'instruction d'origine sauf si
   vous voulez délibérément supprimer son effet.
4. Activez et désactivez le script plusieurs fois pour tester. Le
   programme cible doit survivre aux deux, à chaque fois.

## Conseils

- Préférez les scans AOB aux adresses fixes ; ces dernières
  cessent de fonctionner à la prochaine mise à jour du jeu.
- Gardez les motifs aussi courts que possible, tout en restant
  uniques. L'assembleur vous prévient quand un motif correspond à
  plusieurs endroits.
- Les scripts peuvent intégrer du [Lua](Lua.md) avec des blocs
  `{$lua}`, pour les tâches de préparation plus simples en Lua qu'en
  assembleur.

Retour à [Home](Home.md).
