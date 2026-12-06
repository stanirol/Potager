# Potager — carnet local de jardinage

PWA française responsive pour iPhone/iPad, déployable sur GitHub Pages. Les données de l’utilisateur sont conservées localement dans le navigateur (`localStorage`, clé `potager-v1`). Aucune synchronisation distante n’est fournie.

## Profil et jardins

La vue Profil permet de gérer plusieurs jardins indépendants : nom, commune/code postal, zone climatique, exposition, surface, type de sol et notes. Créer et modifier se fait dans des formulaires modaux ; un jardin peut être activé, supprimé (au moins un jardin doit rester) ou transféré. L’export produit un fichier JSON ; l’import vérifie son format avant de proposer le remplacement explicite de l’ensemble des données locales.

Cette interaction reprend de l’application multisport fournie les choix de gestion locale sans compte, la collection de profils sélectionnables, la création/modification/suppression, l’export/import manuel et la confirmation avant remplacement. Les notions de plans d’entraînement, données de santé, chiffrement et partage sportif n’ont pas été reprises.

## Calendrier saisonnier

Le calendrier propose une vue mois (12 mois) et une vue semaines ISO (1–53, avec semaine courante marquée). Il liste les fenêtres indicatives des plantes du catalogue, distingue semis sous abri/pleine terre et inclut plantations, entretien et récoltes. Les décalages simplifiés sont : océanique 0, continental +1 mois, méditerranéen −1 mois et montagnard +2 mois. Les repères sont des approximations biologiques, non des dates certaines ; observer le sol et la météo locale. Jardinage bio uniquement.

## Développement/tests

Ouvrir `index.html` pour développement (les suggestions complètes de communes requièrent un serveur HTTP). Lancer les tests :

```sh
node --test tests.mjs
```

Les scripts `calendar-core.js` et `profile-store.js` sont des modules sans dépendance DOM, chargés aussi dans le précache du service worker. Après toute modification hors ligne, le cache est incrémenté dans `sw.js`.
