# Potager — carnet local de jardinage

PWA française responsive pour iPhone/iPad, déployable sur GitHub Pages. Les données de l’utilisateur sont conservées localement dans le navigateur (`localStorage`, clé `potager-v1`). Aucune synchronisation distante n’est fournie.

## Profil et jardins

La vue Profil permet de gérer plusieurs jardins indépendants : nom, commune/code postal, zone climatique, exposition, surface, type de sol et notes. Créer et modifier se fait dans des formulaires modaux ; un jardin peut être activé ou supprimé, y compris le dernier. La suppression demande confirmation et efface les cultures, le journal et les rappels associés ; elle est irréversible. Il est conseillé d’exporter les données JSON avant suppression. Supprimer le dernier jardin ramène à l’écran de création initial ; si le jardin actif est supprimé, un autre jardin restant est activé automatiquement. L’export produit un fichier JSON ; l’import vérifie son format avant de proposer le remplacement explicite de l’ensemble des données locales.

La gestion des profils reste locale, sans compte, avec création, modification, suppression, export et import manuels. Les notions de plans d’entraînement, données de santé, chiffrement et partage sportif n’ont pas été reprises.

## Calendrier saisonnier

Le calendrier propose une vue mois (12 mois) et une vue semaines ISO (1–53, avec semaine courante marquée). Il liste les fenêtres indicatives des plantes du catalogue, regroupées en sections distinctes : semis sous abri, semis en pleine terre, plantations en pleine terre, entretien et récoltes. Chaque section non vide indique son nombre d’éléments ; chaque ligne conserve le bouton « Noter » et la mention « repère indicatif ». Ce regroupement s’applique aux vues mensuelle et hebdomadaire. Les décalages simplifiés sont : océanique 0, continental +1 mois, méditerranéen −1 mois et montagnard +2 mois. Les repères sont des approximations biologiques, non des dates certaines ; observer le sol et la météo locale. Jardinage bio uniquement.

## Développement/tests

Ouvrir `index.html` pour développement (les suggestions complètes de communes requièrent un serveur HTTP). Lancer les tests :

```sh
node --test tests.mjs
```

Les scripts `calendar-core.js` et `profile-store.js` sont des modules sans dépendance DOM, chargés aussi dans le précache du service worker. Après toute modification hors ligne, le cache est incrémenté dans `sw.js`.


### Méthode et sources des fenêtres
Les fenêtres du calendrier sont des **repères indicatifs**, pas des dates certaines. Elles résultent d'un recoupement de calendriers horticoles publiés par Rustica (tableau général des semis, calendrier par climat et conseils sur les légumes du soleil), Gerbeaud (tableau des semis) et Truffaut (fiche courgette), ainsi que du calendrier de Potager Bio. Les mois sont des plages moyennes, simplifiées puis décalées selon les zones présentes dans l'application (océanique, continental, méditerranéen, montagnard). Les semis sous abri, semis directs et plantations sont séparés : notamment, les semis de tomate, aubergine et poivron sont sous abri ; les semis directs des cultures frileuses ne commencent pas avant le réchauffement printanier, et la courgette n'est pas proposée en pleine terre en mars. Les données ne sont pas une prescription agronomique exhaustive : altitude, exposition, type/température du sol, abris, variétés et météo de l'année peuvent décaler fortement les gestes. Vérifier les conditions locales et les indications du semencier.

Sources consultées (pages consultées le 6 décembre 2026) :
- Rustica, « Les périodes de semis et plantations au potager selon le climat » : https://www.rustica.fr/meteo-et-travaux-saison/principales-periodes-semis-plantations,9200.html
- Rustica, « Tableau des semis de légumes au potager » : https://www.rustica.fr/meteo-et-travaux-saison/tableau-semis-legumes-potager,6764.html
- Rustica, « Quand planter aubergines et poivrons selon votre climat ? » : https://www.rustica.fr/meteo-et-travaux-saison/quand-planter-legumes-soleil,8319.html
- Gerbeaud, « Mémento des semis de légumes » : https://www.gerbeaud.com/jardin/fiches/legumes-semis-memento.php
- Truffaut, « Courgette : variétés, plantation et culture » : https://www.truffaut.com/courgette-varietes-plantation-culture.html
- Potager Bio, « Que semer ce mois-ci ? Le calendrier des semis du potager » : https://potager-bio.fr/outils/calendrier-semis

## Plan du jardin (v1.1.1)

Depuis **Mon jardin**, ouvrez **Plan du jardin**. Les plans (créer, renommer, dupliquer, supprimer avec confirmation) sont rattachés au jardin concerné. Dessinez un terrain rectangulaire en mètres, puis ajoutez des bacs, parcelles, allées ou zones de culture avec le formulaire. Le type « Bac » est présélectionné ; les valeurs sont normalisées (accents et casse), et le formulaire valide les dimensions/couleur avec un message explicite. Déplacez les espaces et redimensionnez-les au doigt ou à la souris. Le pas de grille est de 10 cm ; utilisez le curseur pour zoomer.

Dans un bac, une parcelle ou une zone, « Planter » génère une grille de plants à partir des espacements recommandés (valeurs indicatives) du catalogue. La fiche d’un espace permet d’ajouter manuellement un plant à une position donnée et la légende permet de retirer les plants individuellement. Les cercles représentent les espacements ; orange signale un chevauchement. Les fiches plante rappellent les mois de semis sous abri, de semis en pleine terre et de récolte comme **repère indicatif**.

Les plans sont stockés séparément sous `potager-garden-plans-v1` et inclus dans les exportations JSON. Les imports historiques restent acceptés ; l’import d’un export v1.1 restaure aussi ses plans. La suppression du jardin efface ses plans. La table indicative d’espacements suit les plantes réellement présentes dans ce catalogue (32 entrées).

Tests logiques : `node --test tests.mjs`.
