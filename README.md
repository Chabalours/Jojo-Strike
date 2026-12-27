# Jojo Strike, Opération Gamelle

![Jojo Strike](apercu.png)

Slurpax a volé les gamelles et dispersé la bande. Mauvaise idée : Jojo a un hélico, un aimant, et il n'a pas mangé.

Un jeu d'hélicoptère en 3D, à La Réunion, avec Jojo, Switty, Reine, Nevada, Nestor, Poutine, Belette et Bringelle. Tous existent vraiment.

Deux grandes cartes, treize missions et un mode Survie : la côte et son volcan, puis Les Hauts, un cirque avec ses îlets, ses cascades et ses tangues.

## Nouveautés de la version 2.1

- **Felcia** : une nouvelle mission, au large de la côte ouest. Une baleine à bosse est prise dans les filets de Slurpax, et son petit, Ti Plouf, s'est perdu.
- **La mer est ouverte** au-delà de la barrière de corail.
- **Deux manettes en même temps**, une par joueur, même de marques différentes. Chacune garde ses propres boutons, et un bouton permet d'échanger les pilotes.
- Si une manette se débranche en vol, le jeu se met en pause.

L'installeur 2.1 s'installe par-dessus la version précédente et garde la partie en cours.

## Nouveautés de la version 2.0

**À deux sur le même PC**

- **Deux hélicos à l'écran** : Jojo dans le sien, Nevada dans La Mistoufle.
- **Survie et campagne à deux**, avec croquettes, améliorations et vies partagées.
- **Repêchage** : si l'un tombe, l'autre a quinze secondes pour le récupérer au treuil.
- **Un seul clavier suffit** : la visée du joueur 2 est automatique. Une manette marche aussi.

**Bringelle, la ninja**

- Elle apparaît pendant la mission de nuit, puis suit Jojo de loin. Deux yeux dans l'ombre, une baffe, et plus personne.

**Un nouveau menu**

- **Missions** : on peut rejouer toutes celles déjà accomplies.
- **Hangar** : tous les hélicos d'un coup d'œil, un pour chaque joueur.
- **Paramètres** : difficulté, son, éclaboussures (aucune au départ), et boutons de la manette au choix, Xbox ou PlayStation.

## Jouer

- **Windows** : télécharger `Jojo-Strike-Setup.exe` dans la page Releases. Le jeu n'est pas signé, donc Windows peut afficher un avertissement au premier lancement.
- **Navigateur** : ouvrir `index.html` dans Edge, Chrome ou Firefox. Aucune connexion nécessaire.

## Commandes

| Touche | Action |
| --- | --- |
| ZQSD ou flèches | piloter |
| Souris, clic gauche | viser, mitrailleuse |
| Clic droit ou F | missile |
| Espace | treuil, puis lâcher ou lancer |
| Maj | tonneau |
| B | boutique, au-dessus de la base |
| P, M, G | pause, son, plein écran |

La manette fonctionne aussi. Ses boutons se règlent dans Paramètres, Manette.

### À deux

| Action | Joueur 1 | Joueur 2 |
| --- | --- | --- |
| Piloter | ZQSD | flèches |
| Viser et tirer | souris | automatique |
| Missile | F ou clic droit | `;` ou 1 du pavé |
| Tonneau | Maj gauche | `:` ou 2 du pavé |
| Treuil | Espace | `!`, Entrée ou 0 du pavé |

Le bouton « J1 sans souris » donne aussi la visée automatique au joueur 1. Une seule manette pilote le joueur 2 ; avec deux manettes, chacun a la sienne. Le bouton « Échanger les manettes » inverse les pilotes.

## Fabriquer l'application Windows

Avec Node.js : `npm install`, puis `npm run exe`. L'installeur se fabrique tout seul dans l'onglet Actions, « Installeur Windows », « Run workflow ».

## Crédits

Une idée de David, réalisée par David et Claude. Felcia a été baptisée par Sacha. Aucun animal n'a été maltraité. Deux ont été réveillés.

Un hommage de fans à Desert Strike (1992), sans lien avec Electronic Arts.

Bibliothèque three.js (licence MIT), polices Bowlby One et Barlow Semi Condensed (licence OFL). Les licences sont dans le dossier `licences`.
