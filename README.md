# Potager — PWA statique

Carnet de jardinage en français, reconstruit en HTML, CSS et JavaScript natifs, sans dépendance externe, service distant, compte, traceur ni étape de compilation. Tous les repères calendaires et météorologiques sont **indicatifs** ; la météo intégrée porte clairement le libellé « Données de démonstration ».

## Installer sur iPhone ou iPad

1. Ouvrez l'adresse publiée dans **Safari**.
2. Touchez **Partager** (carré avec flèche), puis **Sur l’écran d’accueil**.
3. Confirmez l’ajout. Une connexion est requise lors du premier chargement ; ensuite le service worker met les fichiers de l’application en cache pour usage hors ligne.

## Publier à la racine de GitHub Pages

1. Déposez les fichiers de cette archive à la racine du dépôt `stanirol.github.io` (ou de la branche utilisée).
2. Dans **Settings > Pages**, choisissez **Deploy from a branch**, la branche `main` et **/(root)**, puis enregistrez.
3. Attendez la publication et ouvrez l’URL GitHub Pages dans Safari. `index.html` est la page d’entrée ; le README n’est pas l’application.

Les chemins manifestes/service worker sont relatifs (`./`) pour accepter un hébergement sous-chemin. `potager-pwa-plat.zip` place aussi les icônes à la racine afin de faciliter l’envoi de fichiers un par un depuis un iPhone/iPad.

## Fonctionnalités

- Cinq onglets : Mon jardin, Calendrier, Conseils, Journal, Profil ; interface adaptée mobile et tablette et respect de la safe area.
- Prénom facultatif, jardins multiples, 33 communes françaises au catalogue (dont Le Poët, 05300), recherche tolérante aux accents, séparateurs et saisies partielles, suggestions cliquables, localisation facultative et quatre zones climatiques simplifiées. Les codes postaux hors catalogue sont conservables avec zone choisie manuellement ou estimation départementale indicative. GPS facultatif seulement après clic et consentement.
- Catalogue de 32 plantes ; fenêtres mensuelles indicatives par zone, ajout/retrait de cultures et tâches de saison.
- Météo de démonstration déterministe, jamais une prévision réelle ; au plus deux alertes de gel (≤ 0 °C) ou de chaleur (≥ 32 °C), modérées et explicatives. Le module `weather-provider.js` est remplaçable.
- Conseils de prévention naturelle ; aucun pesticide/produit de synthèse conseillé et signalement « À vérifier avec un spécialiste » lorsque pertinent.
- Journal daté (plantation, tâche, observation, récolte), photo facultative redimensionnée avant stockage local.
- Préférences de rappels affichés dans l’application, export JSON et suppression confirmée.

## Vie privée, données locales et limites

Les données sont conservées dans le localStorage du navigateur sur cet appareil. Elles ne sont pas transmises, vendues ou suivies par traceur ; pas de compte ni synchronisation. Le stockage du navigateur peut être effacé par iOS et sa capacité n’est pas garantie : exportez régulièrement une sauvegarde JSON. Les photos peuvent occuper l’espace local disponible.

La météo, les périodes et les zones sont simplifiées et simulées ; vérifiez les dates dans votre microclimat. Les alertes ne sont ni des prévisions ni des certitudes. Les notifications natives ne sont pas disponibles de façon fiable sur les PWA iOS : les rappels sont uniquement affichés dans l’application, pas envoyés quand elle est fermée. GPS, s’il est utilisé, requiert une autorisation du navigateur et une connexion sécurisée ; les coordonnées ne sont pas conservées. Pas de diagnostic automatique d’image ni de communauté.

## Tests

La recherche reconnaît notamment « 05300 le poet » ; un jardin peut aussi être créé sans localisation ou avec une zone choisie manuellement.

Lancer les tests de logique pure avec **Node.js 18+** :

```sh
node --test tests.mjs
```

Servir statiquement (le service worker exige un contexte HTTP/HTTPS, pas `file://`) :

```sh
python3 -m http.server 8000
```

Puis ouvrir `http://localhost:8000`. En production, GitHub Pages fournit HTTPS.
