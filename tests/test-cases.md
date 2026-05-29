# 📋 Cas de Tests — SMA Irrigation Intelligente

## Phase 1 — Environnement & Météo

| ID | Description | Procédure | Résultat Attendu | ✅/❌ |
|----|-------------|-----------|------------------|------|
| UT1.1 | Initialisation des patches | Cliquer `setup` | 3 couleurs de sols visibles sur la grille | ⬜ |
| UT1.2 | Évaporation différentielle | Lancer 100 ticks sans pluie | Le sol sableux perd l'humidité ~3× plus vite que l'argileux | ⬜ |
| UT1.3 | Contrainte humidité | Observer après fortes pluies | Humidité ne dépasse jamais 100% | ⬜ |
| UT1.4 | Changement de saison | Lancer 365 ticks | Saison change automatiquement | ⬜ |

## Phase 2 — Capteurs IoT

| ID | Description | Procédure | Résultat Attendu | ✅/❌ |
|----|-------------|-----------|------------------|------|
| UT2.1 | Bruit gaussien | Activer debug-mode, observer | Valeurs capteur ≠ valeur réelle, écart ≤ 3% | ⬜ |
| UT2.2 | Décharge batterie | Lancer 1000 ticks | Batterie réduite de 10% exactement | ⬜ |
| UT2.3 | Changement statut low-battery | Attendre batterie = 19% | Capteur passe orange | ⬜ |
| UT2.4 | Capteur mort | Batterie = 0% | Capteur gris, plus de transmission | ⬜ |
| UT2.5 | Comptage capteurs actifs | Moniteur `Capteurs Actifs` | Diminue avec le temps | ⬜ |

## Phase 3 — Moteur de Décision

| ID | Description | Procédure | Résultat Attendu | ✅/❌ |
|----|-------------|-----------|------------------|------|
| UT3.1 | Déclenchement irrigation | Humidité globale < 30% | `global-irrigation-order = true` | ⬜ |
| UT3.2 | Arrêt irrigation | Humidité globale > 70% | `global-irrigation-order = false` | ⬜ |
| UT3.3 | Hystérésis | Humidité entre 30%-70% | Ordre ne change pas | ⬜ |
| UT3.4 | Capteurs morts ignorés | 50% capteurs morts | Décision reste cohérente | ⬜ |

## Phase 4 — Irrigation

| ID | Description | Procédure | Résultat Attendu | ✅/❌ |
|----|-------------|-----------|------------------|------|
| UT4.1 | Zone d'effet | Observer les patches bleus | Seuls les patches dans le rayon (≤15) sont arrosés | ⬜ |
| UT4.2 | Arrosage conditionnel | Patches humides dans la zone | Non arrosés si humidité ≥ seuil_bas | ⬜ |
| UT4.3 | Comptage eau | Moniteur `Eau Totale (L)` | S'incrémente à chaque tick d'arrosage | ⬜ |

## Scénarios de Bout en Bout

| ID | Scénario | Durée | Critère de Succès | ✅/❌ |
|----|----------|-------|-------------------|------|
| SC1 | 30 jours sans pluie | 720 ticks | Humidité maintenue > 30% | ⬜ |
| SC2 | Fortes pluies | 240 ticks | Irrigation ne se déclenche pas | ⬜ |
| SC3 | Panne 50% capteurs | 500 ticks | Système dégradé mais fonctionnel | ⬜ |
| SC4 | 1 année complète | 8760 ticks | Stable, WUE > 1.5, pas de crash | ⬜ |
