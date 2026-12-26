# Méthode

Pourquoi le modèle est fait ainsi, et vers quoi il va. Cette page sert à Paul et à qui fait
évoluer la structure. L'IA n'a pas à la lire pour coder une fiche : `AGENTS.md` lui suffit.

## L'idée

Paul pilote, l'IA écrit le code. Trois ressources sont rares, et chaque règle du modèle existe
pour en économiser une.

- **L'attention de Paul.** Il décide, essaie et fusionne. Il ne relit pas le code ligne à ligne
  et n'attend pas devant un écran.
- **La mémoire de travail de l'IA.** Passé une certaine quantité de texte lu et écrit, la
  conversation est résumée : l'IA y perd du temps et de la précision.
- **Le temps de la machine.** Le PC fait tourner à la fois la page, le navigateur, les tests et
  l'IA. GitHub Actions se compte en minutes.

Une règle qui n'économise aucune des trois n'a pas sa place ici.

Le cas qui a fondé cette page : dans un projet né du modèle, une fiche de 44 critères a demandé
une session de 2 h 25. La conversation a été résumée 19 minutes après le début du code, les
contrôles ont tourné 34 minutes, et des messages de Paul ont attendu douze minutes. Les trois
ressources étaient touchées, et la vitesse des tests n'était pas la première cause.

## Les sept points

### 1. Une unité de travail courte

Une fiche, une session, une pull request.

- La fiche est fusionnée avant le code, puis la session repart de zéro.
- Une fiche tient en une quinzaine de critères. Au-delà, l'IA propose où la couper et Paul décide.
- Raison : la taille de la fiche pèse plus que tout le reste sur la durée d'une session.

### 2. Des textes courts, rangés par sujet

Ce que l'IA lit à chaque session reste petit : consignes, vision, décisions, code et tests.

- Un fichier qui grossit à chaque fiche se découpe par sujet, vers 800 lignes.
- Les consignes disent où chercher, pour que l'IA ne lise que la partie concernée.
- Un découpage déplace les lignes sans les retaper, et prouve que rien n'a changé.

### 3. Une preuve à deux vitesses

- Les tests sont écrits depuis les critères de la fiche, avant le code.
- `pnpm check` reste sous une minute : il tourne à chaque commit et à chaque fin de réponse.
- Ce qui est lent, comme des tests dans un navigateur, va dans une commande à part, lancée une
  fois avant de pousser.
- GitHub refait tout, sur une machine neuve.
- Un test qui échoue sans lien avec le travail se relance une fois, puis se signale à Paul.
- Un relecteur qui ne peut que lire part de la fiche et voit ce que les tests ne voient pas.

### 4. Des garde-fous automatiques plutôt que des consignes

Une consigne s'oublie dans une longue session ; un hook ou une règle de GitHub, non.

- Le hook Stop lance `pnpm check` et ne renvoie l'IA au travail qu'une fois.
- Un hook garde les tests existants au moment du push.
- `main` est protégée, et Paul seul fusionne.
- Un garde-fou qui doit tenir sans Paul refuse ; il ne demande pas. Chacun est essayé dans le
  mode de permission réellement utilisé.

### 5. Un profil de la machine

La structure s'ajuste à la machine au lieu de la supposer. Quelques lignes par projet :

- la machine : cœurs, mémoire, et ce qui reste ouvert pendant le travail ;
- la durée mesurée de chaque commande, sur le PC et sur GitHub ;
- ce qui en découle : toute limite de temps vaut au moins le double de la durée mesurée ; le
  nombre de sessions menées en même temps ; ce qui tourne sur le PC, sur GitHub ou sur un serveur.

Deux règles vont avec :

- Mesurer dans les conditions du travail réel, la page et le navigateur ouverts, pas sur un PC
  au repos.
- Un test qui lance l'application lui donne son port, ses données et son cache : il tourne à
  côté de `pnpm dev`.

Le profil se remesure quand la machine change ou qu'une durée double.

### 6. Des mesures après coup, pas à chaque fiche

Sans chiffres, la structure ne peut pas s'adapter. Mais les relever à chaque fiche coûte plus
qu'il ne rapporte.

- Paul voit déjà la durée d'une session, et le résumé d'une conversation s'affiche dans le
  terminal.
- L'IA ne peut pas compter seule ce qu'elle a lancé : après un résumé, elle l'a oublié.
- Le journal de la session garde tout : sa durée, les contrôles lancés, les résumés. Son format
  est interne à Claude Code et peut changer avec lui. Il se lit une fois, pendant une analyse, et non
  par un script à entretenir dans chaque projet.

Quand une session paraît longue, ou après la première fiche qui suit un changement de règle, une
analyse compare ses chiffres à ceux d'une session de référence.

### 7. Une boucle d'adaptation

- **Des signaux lancent une analyse** : une session de plus d'une heure, une conversation
  résumée, un `pnpm check` de plus d'une minute, un fichier de plus de 800 lignes, un test relancé.
- **L'analyse se fait à part**, dans une copie du projet, sans rien modifier. Elle mesure avant
  de proposer, et finit par un rapport.
- **Une évolution s'essaie dans `claudia`**, puis se recopie ici, par une fiche et une petite
  pull request.
- **Elle revient ensuite dans les projets déjà nés du modèle.** Ils ne la reçoivent pas seuls :
  sans ce retour, chaque projet garde la structure du jour de sa naissance.

## Où en est le modèle

Chaque ligne de la dernière colonne demande une fiche. Raccourcir ce tableau à mesure.

| Point | En place | À mettre en place |
| --- | --- | --- |
| 1. Unité courte | Fiche avant le code, `/coder`, session neuve | La quinzaine de critères, dans `specs/MODELE.md`, `docs/decisions.md` et `/coder` |
| 2. Textes courts | `AGENTS.md`, `docs/vision.md`, `docs/decisions.md` | Le seuil de découpage et la consigne de lecture |
| 3. Deux vitesses | Tests avant le code, `pnpm check`, contrôle GitHub, relecteur | La règle de la minute, la commande à part, la relance unique |
| 4. Garde-fous | Deux hooks, `main` protégée, fusion par Paul | L'essai de chaque garde-fou dans le mode de permission utilisé |
| 5. Profil de la machine | Rien | Le profil, la règle du double, la règle du cache à part |
| 6. Mesures après coup | Le journal de chaque session, sur le PC | Rien : une analyse le lit quand il le faut |
| 7. Adaptation | `claudia` comme terrain d'essai | Les signaux, et le retour vers les projets existants |
