# Décisions

Une entrée par décision de Paul, avec sa raison. N'y noter que ce qu'une IA
pourrait défaire en croyant bien faire. Quand une décision change, modifier son
entrée et dire pourquoi.

## Projet

À remplir avec Paul.

## Outils

Repris du modèle, à confirmer pour ce projet.

- **pnpm.** Il signale une bibliothèque utilisée sans être déclarée.
- **TypeScript, Vite et Vitest.** Vite sert la page pendant le développement et
  construit les fichiers finaux ; Vitest réutilise sa configuration.
- **jsdom pour tester la page.** Pas de navigateur à installer, pour rester économe
  sur GitHub Actions. Il ne voit ni la mise en page ni la vraie touche Entrée : cela
  s'essaie dans Chrome.

## Méthode

Reprise du modèle, éprouvée dans le projet `claudia`.

- **Une fiche fusionnée avant le code**, puis une session neuve. Corriger une fiche
  coûte une phrase ; corriger le code coûte tout un tour.
- **`/coder`, que Paul seul peut lancer.** Il fixe l'ordre du travail et attend son
  accord sur le plan.
- **Hook Stop avec un seul renvoi au travail.** `pnpm check` ne dépend pas de l'IA,
  et une erreur persistante est signalée à Paul au lieu de la faire tourner en
  boucle.
- **Un hook demande l'accord de Paul avant de pousser un test changé ou supprimé.**
  Des tests affaiblis restent verts : ni le hook Stop ni GitHub ne le voient. Il
  compare les fichiers au moment du push, car l'IA peut les modifier de plusieurs
  façons. Ajouter un test ne demande rien.
- **Un relecteur qui ne peut que lire.** Il part de la fiche et voit ce que les tests
  ne voient pas : test affaibli, code en trop.
- **GitHub refait les contrôles, et `main` les exige.** Zéro approbation requise :
  Paul ne peut pas approuver une pull request ouverte sous son propre compte.
- **Fusion par Paul uniquement.** C'est lui qui essaie le résultat avant de
  l'accepter.
