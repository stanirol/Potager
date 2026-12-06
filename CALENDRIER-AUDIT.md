# Audit et corrections du calendrier des semis

Audit du catalogue de 33 cultures (calendrier, données et méthodes d'affichage) réalisé le 6 décembre 2026. Les mois ci-dessous sont les fenêtres de base, avant le décalage climatique. « Abri » signifie sous abri/au chaud quand la culture le demande ; le modèle regroupe ces modalités, sans garantir une serre chauffée. Pour les zones, le calendrier applique ensuite Océanique 0, Continental +1 mois, Méditerranéen −1 mois, Montagnard +2 mois (modulo annuel). Ce décalage uniforme est une simplification, pas une calibration locale.

## Modifications semis (avant → après, mois de base)

- **Tomate** : février–avril (méthode déduite du mois) → semis sous abri février–mars, aucun semis direct ; plantation mai–juin et récolte juillet–octobre conservées.
- **Courgette** : avril–mai (classification automatique erronée, qui affichait notamment du plein air en mars méditerranéen) → sous abri mars–avril, pleine terre mai–juin ; plantation mai–juin, récolte juillet–septembre conservées.
- **Courge, potiron** : avril–mai, méthode implicite → sous abri mars–avril, pleine terre mai–juin. Plantations et récoltes conservées.
- **Concombre** : avril–mai, méthode implicite → sous abri mars–avril, pleine terre mai–juin ; récolte juillet–septembre conservée.
- **Aubergine, poivron** : février–avril, méthode inférée mais avec ambiguïté → semis uniquement sous abri février–mars ; plantation mai–juin, récolte inchangées.
- **Basilic** : mars–avril confondus avec mai–juin → semis sous abri mars–avril, pleine terre mai–juin ; récolte juin–septembre conservée.
- **Haricot** : mai–juillet, sans méthode → explicitement pleine terre mai–juillet (été du sud à avancer dans le calendrier décalé de la zone Méditerranéen).
- **Maïs doux** : avril–mai, sans méthode → pleine terre mai–juin ; plantations mai–juin et récoltes août–septembre conservées.
- **Carotte** : février–juillet → semis pleine terre mars–juillet ; récoltes juin–octobre conservées.
- **Radis** : février–septembre, méthode ambiguë → semis sous abri février–mars et pleine terre mars–septembre.
- **Laitue** : février–juin, août–septembre confondus → sous abri février–avril ; pleine terre mars–juin et août–septembre.
- **Poireau, chou** : leurs anciennes fenêtres de semis (février–avril et février–juin) sont conservées, mais identifiées explicitement comme semis sous abri/pépinière, pas comme semis directs.
- **Betterave** : mars–juillet → pleine terre avril–juillet.
- **Épinard** : février–avril, août–octobre → pleine terre mars–avril et août–octobre.
- **Persil** : mars–juillet → pleine terre avril–septembre.
- **Ciboulette** : mars–avril → pleine terre février–avril.
- **Pois** : février–avril → pleine terre février–mai.
- **Oignon** : février–mars → pleine terre février–avril.
- **Capucine, souci** : mars–mai (méthode indéterminée) → semis sous abri au début de la fenêtre et semis direct à partir du printemps ; fenêtre étendue jusqu'à juin pour souci. **Bourrache** : mars–avril → pleine terre avril–juin.

Les autres cultures conservent les plages mensuelles enregistrées et sont interprétées en semis pleine terre par défaut, sauf indication sous abri. Les périodes de plantation/repiquage, récolte et entretien ne sont pas réécrites culture par culture. Elles héritent du décalage de zone existant ; la seule correction globale du décalage est Montagnard de +2 à +1 mois afin d'éviter un saut uniforme exagéré par rapport aux repères de début d'été, tout en restant un indicateur grossier. Les fiches catalogue et tâches du jardin distinguent désormais le mode de semis. Les plantations ne doivent pas être confondues avec les semis.

## Cohérence testée

- Aucune pleine terre proposée avant avril pour tomate, courgette, courge, potiron, concombre, aubergine, poivron, basilic, haricot et maïs dans les mois affichés Océanique et Continental.
- Courgette pleine terre absente en mars, notamment dans la vue Méditerranéen ; première fenêtre pleine terre de base en mai.
- Carotte semée en pleine terre mars–juillet en base Océanique.
- Semis abrités pour tomate, aubergine, poivron dans chacune des quatre zones.
- Toute cette suite porte sur des plages mensuelles indicatives, non sur des dates d'échéance ou une garantie d'absence de gel.

## Sources horticoles recoupées

1. Rustica, « Les périodes de semis et plantations au potager selon le climat » (tableau zones et fenêtres de carotte, concombre, courgette, haricot et tomate) : https://www.rustica.fr/meteo-et-travaux-saison/principales-periodes-semis-plantations,9200.html
2. Rustica, « Tableau des semis de légumes au potager » (notamment semis au chaud de tomate/poivron/aubergine, courgette et autres) : https://www.rustica.fr/meteo-et-travaux-saison/tableau-semis-legumes-potager,6764.html
3. Rustica, « Calendrier des semis : les meilleures périodes pour cultiver votre potager » (détails par cultures et récoltes) : https://www.rustica.fr/meteo-et-travaux-saison/calendrier-semis-recoltes-potager,5196.html
4. Rustica, « Quand planter aubergines et poivrons selon votre climat ? » (fenêtres des cultures frileuses par climat) : https://www.rustica.fr/meteo-et-travaux-saison/quand-planter-legumes-soleil,8319.html
5. Gerbeaud, « Mémento des semis de légumes » (modalités, températures et cultures sensibles) : https://www.gerbeaud.com/jardin/fiches/legumes-semis-memento.php
6. Truffaut, « Courgette : variétés, plantation et culture » (sol réchauffé, semis au chaud mars sous climat doux, semis direct après réchauffement) : https://www.truffaut.com/courgette-varietes-plantation-culture.html
7. Potager Bio, « Que semer ce mois-ci ? Le calendrier des semis du potager » (catégories séparées, plages indicative, température du sol) : https://potager-bio.fr/outils/calendrier-semis

## Limites

Les pages consultées ne donnent pas un tableau complet, homogène et comparable pour chacune des 33 cultures et chacune des quatre zones de l'application. Il s'agit donc d'un audit de cohérence/transcription et d'une correction ciblée, non d'une validation d'expert de chaque date de plantation et de récolte. Les fenêtres calendaires nationales varient selon altitude, exposition, type/température du sol, variété, abri et année ; décaler tous les mois de façon uniforme est insuffisant pour refléter chaque microclimat. Tenir compte du semencier et de l'état réel du sol/risque de gel. Jardinage bio uniquement ; aucune certitude affichée.

## Inventaire complet des fenêtres issues du calendrier par zone

Les mois sont les mois affichés après application du décalage de zone au mois de base. Les activités sans fenêtre sont notées « — ». Plantation correspond au champ plant existant, non à un semis. Entretien (care) est omis ici, car la demande d’audit porte sur semis, plantation et récolte.

### Tomate

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | fév, mar | — | mai, jun | jul, aoû, sep, oct |
| Continental | mar, avr | — | jun, jul | aoû, sep, oct, nov |
| Méditerranéen | jan, fév | — | avr, mai | jun, jul, aoû, sep |
| Montagnard | mar, avr | — | jun, jul | aoû, sep, oct, nov |

### Courgette

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | mar, avr | mai, jun | mai, jun | jul, aoû, sep |
| Continental | avr, mai | jun, jul | jun, jul | aoû, sep, oct |
| Méditerranéen | fév, mar | avr, mai | avr, mai | jun, jul, aoû |
| Montagnard | avr, mai | jun, jul | jun, jul | aoû, sep, oct |

### Carotte

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | mar, avr, mai, jun, jul | — | jun, jul, aoû, sep, oct |
| Continental | — | avr, mai, jun, jul, aoû | — | jul, aoû, sep, oct, nov |
| Méditerranéen | — | fév, mar, avr, mai, jun | — | mai, jun, jul, aoû, sep |
| Montagnard | — | avr, mai, jun, jul, aoû | — | jul, aoû, sep, oct, nov |

### Laitue

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | fév, mar, avr | mar, avr, mai, jun, aoû, sep | mar, avr, mai, jun, sep, oct | mai, jun, jul, aoû, sep, oct |
| Continental | mar, avr, mai | avr, mai, jun, jul, sep, oct | avr, mai, jun, jul, oct, nov | jun, jul, aoû, sep, oct, nov |
| Méditerranéen | jan, fév, mar | fév, mar, avr, mai, jul, aoû | fév, mar, avr, mai, aoû, sep | avr, mai, jun, jul, aoû, sep |
| Montagnard | mar, avr, mai | avr, mai, jun, jul, sep, oct | avr, mai, jun, jul, oct, nov | jun, jul, aoû, sep, oct, nov |

### Haricot

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | mai, jun, jul | — | jul, aoû, sep |
| Continental | — | jun, jul, aoû | — | aoû, sep, oct |
| Méditerranéen | — | avr, mai, jun | — | jun, jul, aoû |
| Montagnard | — | jun, jul, aoû | — | aoû, sep, oct |

### Pomme de terre

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | mar, avr, mai | jun, jul, aoû, sep |
| Continental | — | — | avr, mai, jun | jul, aoû, sep, oct |
| Méditerranéen | — | — | fév, mar, avr | mai, jun, jul, aoû |
| Montagnard | — | — | avr, mai, jun | jul, aoû, sep, oct |

### Poireau

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | fév, mar, avr | — | mai, jun, jul | jan, fév, sep, oct, nov, déc |
| Continental | mar, avr, mai | — | jun, jul, aoû | jan, fév, mar, oct, nov, déc |
| Méditerranéen | jan, fév, mar | — | avr, mai, jun | jan, aoû, sep, oct, nov, déc |
| Montagnard | mar, avr, mai | — | jun, jul, aoû | jan, fév, mar, oct, nov, déc |

### Radis

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | fév, mar | mar, avr, mai, jun, jul, aoû, sep | — | mar, avr, mai, jun, jul, aoû, sep, oct |
| Continental | mar, avr | avr, mai, jun, jul, aoû, sep, oct | — | avr, mai, jun, jul, aoû, sep, oct, nov |
| Méditerranéen | jan, fév | fév, mar, avr, mai, jun, jul, aoû | — | fév, mar, avr, mai, jun, jul, aoû, sep |
| Montagnard | mar, avr | avr, mai, jun, jul, aoû, sep, oct | — | avr, mai, jun, jul, aoû, sep, oct, nov |

### Ail

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | fév, mar, oct, nov | jun, jul |
| Continental | — | — | mar, avr, nov, déc | jul, aoû |
| Méditerranéen | — | — | jan, fév, sep, oct | mai, jun |
| Montagnard | — | — | mar, avr, nov, déc | jul, aoû |

### Oignon

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | fév, mar, avr | mar, avr | jul, aoû |
| Continental | — | mar, avr, mai | avr, mai | aoû, sep |
| Méditerranéen | — | jan, fév, mar | fév, mar | jun, jul |
| Montagnard | — | mar, avr, mai | avr, mai | aoû, sep |

### Potiron

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | mar, avr | mai, jun | mai, jun | sep, oct |
| Continental | avr, mai | jun, jul | jun, jul | oct, nov |
| Méditerranéen | fév, mar | avr, mai | avr, mai | aoû, sep |
| Montagnard | avr, mai | jun, jul | jun, jul | oct, nov |

### Betterave

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | avr, mai, jun, jul | — | jun, jul, aoû, sep, oct |
| Continental | — | mai, jun, jul, aoû | — | jul, aoû, sep, oct, nov |
| Méditerranéen | — | mar, avr, mai, jun | — | mai, jun, jul, aoû, sep |
| Montagnard | — | mai, jun, jul, aoû | — | jul, aoû, sep, oct, nov |

### Épinard

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | mar, avr, aoû, sep, oct | — | avr, mai, oct, nov, déc |
| Continental | — | avr, mai, sep, oct, nov | — | jan, mai, jun, nov, déc |
| Méditerranéen | — | fév, mar, jul, aoû, sep | — | mar, avr, sep, oct, nov |
| Montagnard | — | avr, mai, sep, oct, nov | — | jan, mai, jun, nov, déc |

### Fraisier

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | mar, avr, aoû, sep | mai, jun, jul |
| Continental | — | — | avr, mai, sep, oct | jun, jul, aoû |
| Méditerranéen | — | — | fév, mar, jul, aoû | avr, mai, jun |
| Montagnard | — | — | avr, mai, sep, oct | jun, jul, aoû |

### Framboisier

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | mar, oct, nov | jun, jul, aoû |
| Continental | — | — | avr, nov, déc | jul, aoû, sep |
| Méditerranéen | — | — | fév, sep, oct | mai, jun, jul |
| Montagnard | — | — | avr, nov, déc | jul, aoû, sep |

### Basilic

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | mar, avr | mai, jun | mai, jun | jun, jul, aoû, sep |
| Continental | avr, mai | jun, jul | jun, jul | jul, aoû, sep, oct |
| Méditerranéen | fév, mar | avr, mai | avr, mai | mai, jun, jul, aoû |
| Montagnard | avr, mai | jun, jul | jun, jul | jul, aoû, sep, oct |

### Persil

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | avr, mai, jun, jul, aoû, sep | — | jun, jul, aoû, sep |
| Continental | — | mai, jun, jul, aoû, sep, oct | — | jul, aoû, sep, oct |
| Méditerranéen | — | mar, avr, mai, jun, jul, aoû | — | mai, jun, jul, aoû |
| Montagnard | — | mai, jun, jul, aoû, sep, oct | — | jul, aoû, sep, oct |

### Ciboulette

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | fév, mar, avr | — | avr, mai, jun, jul, aoû, sep |
| Continental | — | mar, avr, mai | — | mai, jun, jul, aoû, sep, oct |
| Méditerranéen | — | jan, fév, mar | — | mar, avr, mai, jun, jul, aoû |
| Montagnard | — | mar, avr, mai | — | mai, jun, jul, aoû, sep, oct |

### Thym

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | mar, avr, mai | mai, jun, jul, aoû |
| Continental | — | — | avr, mai, jun | jun, jul, aoû, sep |
| Méditerranéen | — | — | fév, mar, avr | avr, mai, jun, jul |
| Montagnard | — | — | avr, mai, jun | jun, jul, aoû, sep |

### Menthe

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | mar, avr, mai | mai, jun, jul, aoû, sep |
| Continental | — | — | avr, mai, jun | jun, jul, aoû, sep, oct |
| Méditerranéen | — | — | fév, mar, avr | avr, mai, jun, jul, aoû |
| Montagnard | — | — | avr, mai, jun | jun, jul, aoû, sep, oct |

### Romarin

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | mar, avr, mai | avr, mai, jun, jul |
| Continental | — | — | avr, mai, jun | mai, jun, jul, aoû |
| Méditerranéen | — | — | fév, mar, avr | mar, avr, mai, jun |
| Montagnard | — | — | avr, mai, jun | mai, jun, jul, aoû |

### Capucine

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | mar, avr | avr, mai | — | jun, jul, aoû, sep, oct |
| Continental | avr, mai | mai, jun | — | jul, aoû, sep, oct, nov |
| Méditerranéen | fév, mar | mar, avr | — | mai, jun, jul, aoû, sep |
| Montagnard | avr, mai | mai, jun | — | jul, aoû, sep, oct, nov |

### Souci

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | mar, avr | avr, mai, jun | — | jun, jul, aoû, sep, oct |
| Continental | avr, mai | mai, jun, jul | — | jul, aoû, sep, oct, nov |
| Méditerranéen | fév, mar | mar, avr, mai | — | mai, jun, jul, aoû, sep |
| Montagnard | avr, mai | mai, jun, jul | — | jul, aoû, sep, oct, nov |

### Bourrache

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | avr, mai, jun | — | jun, jul, aoû, sep |
| Continental | — | mai, jun, jul | — | jul, aoû, sep, oct |
| Méditerranéen | — | mar, avr, mai | — | mai, jun, jul, aoû |
| Montagnard | — | mai, jun, jul | — | jul, aoû, sep, oct |

### Concombre

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | mar, avr | mai, jun | mai, jun | jul, aoû, sep |
| Continental | avr, mai | jun, jul | jun, jul | aoû, sep, oct |
| Méditerranéen | fév, mar | avr, mai | avr, mai | jun, jul, aoû |
| Montagnard | avr, mai | jun, jul | jun, jul | aoû, sep, oct |

### Poivron

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | fév, mar | — | mai, jun | aoû, sep, oct |
| Continental | mar, avr | — | jun, jul | sep, oct, nov |
| Méditerranéen | jan, fév | — | avr, mai | jul, aoû, sep |
| Montagnard | mar, avr | — | jun, jul | sep, oct, nov |

### Aubergine

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | fév, mar | — | mai, jun | aoû, sep, oct |
| Continental | mar, avr | — | jun, jul | sep, oct, nov |
| Méditerranéen | jan, fév | — | avr, mai | jul, aoû, sep |
| Montagnard | mar, avr | — | jun, jul | sep, oct, nov |

### Chou

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | fév, mar, avr, mai, jun | — | avr, mai, jun, jul | jun, jul, aoû, sep, oct, nov |
| Continental | mar, avr, mai, jun, jul | — | mai, jun, jul, aoû | jul, aoû, sep, oct, nov, déc |
| Méditerranéen | jan, fév, mar, avr, mai | — | mar, avr, mai, jun | mai, jun, jul, aoû, sep, oct |
| Montagnard | mar, avr, mai, jun, jul | — | mai, jun, jul, aoû | jul, aoû, sep, oct, nov, déc |

### Pois

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | fév, mar, avr, mai | — | mai, jun, jul |
| Continental | — | mar, avr, mai, jun | — | jun, jul, aoû |
| Méditerranéen | — | jan, fév, mar, avr | — | avr, mai, jun |
| Montagnard | — | mar, avr, mai, jun | — | jun, jul, aoû |

### Maïs doux

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | mai, jun | mai, jun | aoû, sep |
| Continental | — | jun, jul | jun, jul | sep, oct |
| Méditerranéen | — | avr, mai | avr, mai | jul, aoû |
| Montagnard | — | jun, jul | jun, jul | sep, oct |

### Pommier

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | — | — | mar, oct, nov | aoû, sep, oct |
| Continental | — | — | avr, nov, déc | sep, oct, nov |
| Méditerranéen | — | — | fév, sep, oct | jul, aoû, sep |
| Montagnard | — | — | avr, nov, déc | sep, oct, nov |

### Courge

| Zone | Semis sous abri | Semis pleine terre | Plantation | Récolte |
|---|---|---|---|---|
| Océanique | mar, avr | mai, jun | mai, jun | sep, oct |
| Continental | avr, mai | jun, jul | jun, jul | oct, nov |
| Méditerranéen | fév, mar | avr, mai | avr, mai | aoû, sep |
| Montagnard | avr, mai | jun, jul | jun, jul | oct, nov |

