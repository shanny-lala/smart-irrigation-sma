# Guide d'Utilisation — SMA Irrigation Intelligente

## Démarrage

### 1. Lancer NetLogo
```bash
/opt/NetLogo-6.4.0-64/NetLogo src/smart_irrigation.nlogo
```

### 2. Interface au Premier Lancement

L'interface est divisée en 3 zones :

| Zone | Contenu |
|------|---------|
| **Gauche** | Boutons (setup, go, reset), sliders de paramètres, switch debug |
| **Centre** | Vue du terrain (100×100 patches) |
| **Droite** | Moniteurs KPI + 3 graphiques temps réel |

## Paramètres Disponibles

| Paramètre | Slider | Plage | Défaut | Effet |
|-----------|--------|-------|--------|-------|
| Seuil bas | `moisture-threshold-low` | 10–50 | 30% | Déclenche l'irrigation quand l'humidité descend sous ce seuil |
| Seuil haut | `moisture-threshold-high` | 50–90 | 70% | Arrête l'irrigation quand l'humidité dépasse ce seuil |
| Débit | `debit` | 1–10 | 5 L/h | Volume d'eau distribué par irrigateur actif |
| Nb capteurs | `nb-capteurs` | 10–100 | 30 | Nombre de capteurs déployés (nécessite re-setup) |

> ⚠️ **Note** : Modifier `nb-capteurs` nécessite de recliquer `setup`.

## Code Couleur du Terrain

| Couleur | Signification |
|---------|---------------|
| 🟤 Brun foncé | Sol argileux sec |
| 🟤 Brun clair | Sol argileux humide |
| 🟡 Jaune foncé | Sol sableux sec |
| 🟡 Jaune clair | Sol sableux humide |
| 🟢 Vert foncé | Sol limoneux sec |
| 🟢 Vert clair | Sol limoneux humide |
| 🔵 Bleu | Patch en cours d'irrigation |

## Code Couleur des Capteurs

| Couleur | Statut | Batterie | Probabilité de transmission |
|---------|--------|----------|---------------------------|
| 🟢 Vert | active | > 20% | 95% |
| 🟠 Orange | low-battery | 10–20% | 70% |
| 🔴 Rouge | critical | 0–10% | 40% |
| ⬜ Gris | dead | 0% | 0% |

## Comprendre les Graphiques

### Humidité Moyenne du Sol
- **Ligne bleue** : Humidité mesurée (moyenne des capteurs)
- **Ligne rouge** : Seuil bas (30%) — en dessous = irrigation ON
- **Ligne verte** : Seuil haut (70%) — au dessus = irrigation OFF

> L'hystérésis fait que l'irrigation ne change pas d'état entre les deux seuils.

### Consommation d'Eau
- Courbe cumulée de l'eau distribuée (en Litres)
- Une courbe qui s'aplatit = irrigation efficace (peu d'eau pour maintenir l'humidité)

### État des Capteurs
- Voir l'évolution des 4 états dans le temps
- Les capteurs morts (gris) ne reviennent jamais (batterie non rechargeable dans cette version)

## Scénarios Recommandés

### Scénario 1 : Sécheresse Prolongée
1. Modifier le code : mettre `rain-prob = 0` dans `update-weather`
2. Cliquer `setup`, puis `go`
3. Observer : l'irrigation se déclenche et maintient l'humidité > 30%

### Scénario 2 : Saison des Pluies
1. Mettre `seuil-haut = 90` (très haut)
2. Observer : l'irrigation reste OFF pendant les pluies

### Scénario 3 : Simulation 1 an
1. Laisser tourner la simulation jusqu'à `Jour Simulé = 365`
2. Vérifier : `WUE > 1.5` et `Économie eau > 30%`
