# 🌱 SMA — Simulation d'un Système d'Irrigation Intelligente

> Système Multi-Agents (SMA) simulant un réseau de capteurs IoT et un moteur de décision pour l'irrigation agricole de précision.

## 🎯 Objectif

Réduire la consommation d'eau de **30%** par rapport à un arrosage systématique, tout en maintenant un WUE (Water Use Efficiency) supérieur à **1.5**.

## 🛠️ Prérequis

| Outil | Version | Obligatoire |
|-------|---------|-------------|
| NetLogo | 6.4.0 | ✅ Oui |
| Java (OpenJDK) | 17 | ✅ Oui |
| Git | 2.34+ | Recommandé |

## 🚀 Lancement Rapide

```bash
# Lancer NetLogo
/opt/NetLogo-6.4.0-64/NetLogo

# Ou avec l'alias (après source ~/.bashrc)
netlogo

# Ouvrir directement la simulation
/opt/NetLogo-6.4.0-64/NetLogo src/smart_irrigation.nlogo
```

## 📋 Utilisation

1. Cliquer sur **`setup`** pour initialiser le monde
2. Ajuster les **sliders** :
   - `moisture-threshold-low` : seuil bas (défaut : 30%)
   - `moisture-threshold-high` : seuil haut (défaut : 70%)
   - `debit` : débit des irrigateurs (défaut : 5 L/h)
   - `nb-capteurs` : nombre de capteurs (défaut : 30)
3. Cliquer sur **`go`** pour lancer la simulation
4. Observer les graphiques et les moniteurs KPI

## 🏗️ Architecture

```
Environnement (Patches)
       ↓
Capteurs IoT (Sensors) → Bruit gaussien + Batterie + États
       ↓
Moteur de Décision (Observer) → Hystérésis [seuil_bas, seuil_haut]
       ↓
Irrigateurs (Irrigators) → Arrosage conditionnel dans rayon
       ↓
Retour sur l'Environnement (boucle fermée)
```

## 📊 KPI Suivis

| KPI | Moniteur | Cible |
|-----|---------|-------|
| WUE | `WUE` | > 1.5 |
| Économie d'eau | `Économie eau (%)` | > 30% |
| Humidité moyenne | `Humidité Moy. (%)` | 30%–70% |
| Capteurs actifs | `Capteurs Actifs` | > 80% |
| Stress hydrique | `Stress hydrique (h)` | < 10% du temps |

## 📁 Structure

```
smart-irrigation-sma/
├── src/smart_irrigation.nlogo    ← Simulation principale
├── docs/                         ← Documentation
├── tests/                        ← Cas de tests
├── data/exports/                 ← Exports CSV
└── assets/screenshots/           ← Captures d'écran
```

## 📅 Phases de Développement

| Phase | Statut | Description |
|-------|--------|-------------|
| Phase 1 | ✅ Implémenté | Environnement & Météo |
| Phase 2 | ✅ Implémenté | Réseau de capteurs IoT |
| Phase 3 | ✅ Implémenté | Moteur de décision |
| Phase 4 | ✅ Implémenté | Système d'irrigation |
| Phase 5 | ✅ Implémenté | Interface utilisateur |
| Phase 6 | 🔄 En cours | Calibration |
| Phase 7 | ⏳ Optionnel | IA & Export CSV |

## 📖 Documentation

- [`docs/01-cahier-des-charges.md`](docs/01-cahier-des-charges.md) — CDC complet
- [`docs/02-architecture-detaillee.md`](docs/02-architecture-detaillee.md) — Architecture
- [`docs/03-guide-utilisation.md`](docs/03-guide-utilisation.md) — Guide utilisateur
- [`tests/test-cases.md`](tests/test-cases.md) — Cas de tests

## 📝 Licence

MIT License — Projet Académique / Recherche
