# Modèle de projet codé par l'IA

Paul pilote, l'IA écrit le code. Ce modèle contient les consignes, `/coder`, le
relecteur, deux hooks et le contrôle GitHub. Il est fait pour une page web en
TypeScript.

Pourquoi il est fait ainsi, et ce qui reste à y mettre : [`docs/methode.md`](docs/methode.md).

## Démarrer un projet

1. Sur GitHub : **Use this template**, puis **Create a new repository**.
2. Dans un terminal, en remplaçant `mon-projet` :

   ```
   cd ~/projects
   gh repo clone mon-projet
   cd mon-projet
   pnpm install
   ./scripts/protect-main.sh
   claude
   ```

3. Écrire à Claude :

   ```
   Nouveau projet tiré du modèle. Interroge-moi, puis remplis docs/vision.md,
   docs/decisions.md et le haut d'AGENTS.md. Mets le nom du projet dans
   package.json et index.html, et remplace le README. Ouvre une pull request.
   ```

4. Relire et fusionner.

## Ajouter une fonctionnalité

1. En discuter avec Claude, qui écrit la fiche. La relire et la fusionner.
2. `/clear`, puis `/coder 001`. Accepter ou corriger le plan.
3. Essayer la page, puis fusionner. `/clear` avant la fiche suivante.

La première fiche remplace l'exemple « Bonjour Paul ! » : le hook demandera donc
l'accord de supprimer ses tests.
