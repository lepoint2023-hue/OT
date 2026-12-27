# Office du Tourisme de Sainte-Ode — maquette 3D

Maquette 3D visitable du futur Office du Tourisme (rez-de-chaussée, Rue de la Vallée de l'Ourthe 23E).

**Voir la maquette : https://lepoint2023-hue.github.io/OT/**

## Contenu

| Fichier | Rôle |
|---|---|
| `index.html` | Le site public. Fichier **généré**, à ne pas modifier à la main. |
| `src/maquette.html` | Le code de la maquette : c'est ici qu'on travaille. |
| `src/assets/` | Blason, jonquille, rose et contour de l'arbre. |
| `outils/construire.ps1` | Reconstruit `index.html` à partir de `src/`. |
| `outils/serveur.ps1` | Test sur le PC : http://localhost:8765/ |
| `OT-Sainte-Ode-logo.svg` | Proposition de logo. |

## Modifier la maquette

1. Modifier `src/maquette.html`.
2. Reconstruire : `powershell -ExecutionPolicy Bypass -File outils/construire.ps1`
3. Tester avec `outils/serveur.ps1`.
4. Envoyer sur GitHub (`git commit`, `git push`) : le site public suit en une ou deux minutes.

Toutes les anciennes versions restent consultables dans l'onglet **Commits** du dépôt.

## Cotes

- Accueil : 3,95 m (mur de la porte d'entrée) × 3,87 m, mesuré sur place à quelques cm près.
- Salle de réunion : 2,97 × 4,58 m, idem.
- Les autres pièces suivent le croquis au prorata : à mesurer.
- Passage dégagement ↔ salle de réunion : dessiné à 95 cm, environ 65 cm d'après le croquis.
