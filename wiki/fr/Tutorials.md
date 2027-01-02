# Tutorials

Fork Engine est livré avec les programmes tutoriels classiques : de
petites cibles d'entraînement avec des valeurs connues, conçues
pour apprendre à utiliser l'outil de recherche sans risquer de
perturber un vrai jeu. Ouvrez-les depuis le menu **Help** :

- **Fork Engine Tutorial** - le tutoriel 32 bits. Utilisez
  **Fork Engine (x86)**.
- **Fork Engine Tutorial (x86_64)** - le tutoriel 64 bits. Utilisez
  **Fork Engine (x64)**.
- **Fork Engine Tutorial Games** - quelques petits jeux pour
  s'entraîner quand les bases commencent à paraître faciles.

## Ce que vous apprenez à chaque étape

Le tutoriel couvre les bases, dans l'ordre :

1. Les scans en valeur exacte et la réduction des résultats.
2. Les scans en valeur inconnue (augmentée/diminuée) pour les nombres
   cachés.
3. Les valeurs float et double, comme les barres de vie qui ne sont
   pas des nombres entiers.
4. Trouver ce qui écrit à une adresse, et gérer le code qui
   s'applique à de nombreux objets à la fois.
5. Les pointeurs : des valeurs qui changent à chaque lancement, et
   comment les retrouver. La page [Pointer Scan](Pointer-Scan.md)
   explique comment automatiser cette recherche.
6. L'injection de code avec l'[Auto Assembler](Auto-Assembler.md).
7. Les structures de données, pour qu'une adresse trouvée mène au
   reste des champs d'un objet.

## Comment en tirer le meilleur

- Faites les étapes dans l'ordre la première fois ; les suivantes
  partent du principe que vous avez fait les précédentes.
- Si un scan ne trouve rien, vérifiez d'abord la correspondance des
  builds (tutoriel x86 avec Fork Engine x86), puis relisez le texte
  de l'étape. La [FAQ](FAQ.md) liste les problèmes courants.
- Une fois qu'une étape fonctionne, refaites-la avec une autre
  méthode.
  Par exemple, résolvez l'étape des pointeurs à la main, puis à
  nouveau avec le scanner de pointeurs, et comparez.

Quand le tutoriel devient ennuyeux, vous pouvez passer à un vrai jeu
hors ligne. Commencez par [Attach to Process](Attach-to-Process.md).

Retour à [Home](Home.md).
