# Maquette 3D de l'OT de Sainte-Ode — notes pour reprendre le travail

Répondre en français, en termes simples (la personne n'est pas développeuse).

## Flux de travail
- Source unique : `src/maquette.html`. `index.html` est généré par `outils/construire.ps1` ; ne jamais l'éditer.
- Le script produit aussi `build/ot-sainte-ode-3d.html` (non versionné), à publier sur https://claude.ai/artifact/3po1i2z8LFcMWfB45JYzxh
- GitHub Pages sert la branche `main`, racine : un push met à jour https://lepoint2023-hue.github.io/OT/
- Dépôt public : ni nom, ni adresse e-mail, ni chemin personnel dans les fichiers ou les commits.

## Code
- Three.js r160 chargé par URL complètes jsDelivr `+esm` (pas d'importmap : Firefox restait bloqué sur claude.ai).
- Positions en pixels du croquis, converties en mètres par `W(px,py)`. L'échelle est réglée par tranche (`XK/XS`, `YK/YS`) pour respecter les cotes relevées.
- Placer en mètres : `ox(px,m)`, `oy(py,m)` ; accueil `AX/AY`, salle de réunion `RX/RY`. `P(m)` n'est exact qu'à l'extérieur.
- `place(obj,px,py,face,y,block)` ajoute l'objet et son obstacle ; `wall(...)` les murs et ouvertures ; `ROOMS` les textes et vues.
- Deux faces confondues scintillent : toujours laisser 1 à 2 cm. Un objet invisible (opacité 0) marque quand même les murs : mettre `visible=false`.

## Contrôles avant de publier
- Regarder chaque pièce modifiée à hauteur d'œil, pas seulement d'en haut.
- Tester chaque porte séparément avec les obstacles (rayon du visiteur 0,22 m), en se limitant aux deux pièces qu'elle relie : un test global peut passer par une autre pièce.

## Choix déjà validés
- Pas de rampes extérieures ni de pierre bleue ; murs blancs lisses, sauf le mur en pierre côté fenêtres de l'accueil.
- Cerf coupé en deux par la porte de la cuisine ; vache visible seulement par la fenêtre de la salle de réunion.
- Arbre du dégagement : exactement celui du blason, avec des racines, sans feuilles ni lianes ajoutées, sans texte.
- Rappels du blason : trois roses (cuisine), jonquille (salle de réunion), chêne (dégagement).
