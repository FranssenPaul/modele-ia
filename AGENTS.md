# Nom du projet

À remplir : une ou deux phrases sur le projet.

Avant de proposer une fonctionnalité ou un outil, lire `docs/vision.md` et
`docs/decisions.md`. Y noter toute nouvelle décision de Paul, avec sa raison.
Ne pas y décrire le code.

Ne coder une fonctionnalité qu'à partir d'une fiche de `specs/` fusionnée par
Paul, et s'en tenir à ses critères. Modèle de fiche : `specs/MODELE.md`.

## Commandes

- `pnpm check` : types et tests, à lancer avant chaque commit de code.
- `pnpm build` : compilation, à lancer avant de pousser.
- `pnpm dev` : page de développement.

## Règles

- `src/core/` contient la logique et n'importe rien hors de `src/core/`.
  L'affichage va dans `src/ui/`.
- Écrire les tests depuis les critères de la fiche, dans un commit séparé, avant
  le code.
- Noms de fichiers, de fonctions et de variables en anglais. Textes affichés,
  documents, fiches et commits en français.
- N'écrire dans le dépôt ni mot de passe, ni clé, ni donnée personnelle.
- Économiser GitHub Actions : lancer les contrôles en local et ne pousser que
  s'ils passent, en regroupant les commits. Ne pas pousser pour voir si la CI
  passe : lire le journal d'un échec et le reproduire en local d'abord.

## Autonomie

- Demander à Paul avant d'ajouter une dépendance, ou de modifier ou supprimer
  un test existant.
- Ne jamais pousser sur `main` : passer par une branche et une pull request.
- Ne jamais fusionner une pull request : Paul seul le fait.
- Pour le reste du travail demandé, avancer sans demander, y compris créer une
  branche, commiter et pousser. Regrouper les questions utiles en une fois,
  avec une recommandation.
