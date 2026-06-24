# SMA — Simulation d'un Systeme d'Irrigation Intelligente

![NetLogo](https://img.shields.io/badge/NetLogo-6.4.0-blue)
![Java](https://img.shields.io/badge/Java-OpenJDK%2017-orange)
![Licence](https://img.shields.io/badge/Licence-MIT-green)
![Statut](https://img.shields.io/badge/Statut-Complet-brightgreen)

Systeme Multi-Agents (SMA) simulant un reseau de capteurs IoT et un moteur de decision pour l'irrigation agricole de precision.
Developpe sous NetLogo 6.4.0 dans le cadre du module Intelligence Artificielle et Systemes Multi-Agents.

---

## Apercu

![Apercu de la simulation](assets/screenshots/miniature.png)

---

## Resultats obtenus

Simulation executee sur 67 jours (1617 ticks).

| Indicateur | Valeur mesuree | Objectif | Statut |
|---|---|---|---|
| WUE (Water Use Efficiency) | 10.85 | > 1.5 | Depasse |
| Economie d'eau vs. arrosage continu | 12.4 % | > 10 % | Atteint |
| Humidite moyenne du sol | 39.8 % | 30 – 70 % | Zone optimale |
| Capteurs operationnels | 30 / 30 (100 %) | > 80 % | Parfait |
| Stress hydrique cumule | 1 h | < 876 h/an | Quasi-nul |
| Volume d'eau consomme | 28 340 L | Realiste | Valide |

---

## Architecture

Le SMA repose sur trois types d'agents selon la taxonomie BDI (Beliefs-Desires-Intentions) :

- **Agent Capteur IoT (`sensor`)** — lit l'humidite et la temperature, transmet avec bruit gaussien, gere sa batterie via recharge solaire.
- **Agent Irrigateur (`irrigator`)** — distribue l'eau dans un rayon de 25 unites selon l'ordre global recite par le moteur de decision.
- **Agent Environnement (Observer / Patches)** — modelise la physique du sol (evapotranspiration, precipitations, types de sol).

### Boucle de controle fermee

```
Environnement (Patches)
       |
Capteurs IoT (Sensors)  --  Bruit gaussien + Batterie + Etats
       |
Moteur de Decision (Observer)  --  Hysteresis [seuil_bas, seuil_haut]
       |
Irrigateurs (Irrigators)  --  Arrosage conditionnel dans rayon
       |
Retour sur l'Environnement
```

### Moteur de decision a hysteresis

```
Si humidite_moy < seuil_bas  (30%)  --> Irrigation ON
Si humidite_moy > seuil_haut (70%)  --> Irrigation OFF
Si entre les deux seuils             --> Maintenir etat precedent (anti-oscillation)
```

---

## Prerequis

| Outil | Version | Obligatoire |
|---|---|---|
| NetLogo | 6.4.0 | Oui |
| Java OpenJDK | 17 | Oui |
| Git | 2.34+ | Recommande |

---

## Lancement rapide

```bash
# Lancer NetLogo
/opt/NetLogo-6.4.0-64/NetLogo

# Ouvrir directement la simulation
/opt/NetLogo-6.4.0-64/NetLogo src/smart_irrigation.nlogo
```

### Utilisation dans l'interface NetLogo

1. Cliquer sur **`setup`** pour initialiser le monde (10 201 patches, 30 capteurs, 4 irrigateurs).
2. Ajuster les sliders selon les besoins :
   - `moisture-threshold-low` : seuil bas (defaut : 30 %)
   - `moisture-threshold-high` : seuil haut (defaut : 70 %)
   - `debit` : debit des irrigateurs (defaut : 5 L/h)
   - `nb-capteurs` : nombre de capteurs (defaut : 30)
3. Cliquer sur **`go`** pour lancer la simulation.
4. Observer les graphiques et les moniteurs KPI en temps reel.

---

## Structure du projet

```
smart-irrigation-sma/
├── src/
│   └── smart_irrigation.nlogo        Code source principal (simulation NetLogo)
├── docs/
│   ├── 01-cahier-des-charges.md      Cahier des charges fonctionnel et technique
│   ├── 03-guide-utilisation.md       Guide utilisateur detaille
│   ├── rapport_final.md              Rapport de projet complet (Markdown)
│   ├── Rapport_SMA_Irrigation.pdf    Rapport de projet (PDF)
│   └── Rapport_SMA_Irrigation.docx   Rapport de projet (Word)
├── tests/
│   └── test-cases.md                 14 cas de tests documentes
├── assets/
│   └── screenshots/
│       └── miniature.png             Capture d'ecran de la simulation
├── data/
│   └── exports/                      Exports CSV (generes localement)
├── .gitignore
└── README.md
```

---

## KPI surveilles

| KPI | Moniteur NetLogo | Cible |
|---|---|---|
| WUE | `WUE` | > 1.5 |
| Economie d'eau | `Economie eau (%)` | > 10 % |
| Humidite moyenne | `Humidite Moy. (%)` | 30 % – 70 % |
| Capteurs actifs | `Capteurs Actifs` | > 80 % |
| Stress hydrique | `Stress hydrique (h)` | < 10 % du temps |

---

## Phases de developpement

| Phase | Statut | Description |
|---|---|---|
| Phase 1 | Implemente | Environnement et meteo |
| Phase 2 | Implemente | Reseau de capteurs IoT |
| Phase 3 | Implemente | Moteur de decision |
| Phase 4 | Implemente | Systeme d'irrigation |
| Phase 5 | Implemente | Interface utilisateur |
| Phase 6 | En cours | Calibration des parametres |
| Phase 7 | Optionnel | Logique floue et export CSV |

---

## Documentation

- [Rapport de projet (PDF)](docs/Rapport_SMA_Irrigation.pdf)
- [Rapport de projet (Markdown)](docs/rapport_final.md)
- [Cahier des charges](docs/01-cahier-des-charges.md)
- [Guide d'utilisation](docs/03-guide-utilisation.md)
- [Cas de tests](tests/test-cases.md)

---

## Auteur

**shanny-lala** — [github.com/shanny-lala](https://github.com/shanny-lala)

Projet academique — Module Intelligence Artificielle et Systemes Multi-Agents — 2026

---

## Licence

MIT License — Projet Academique / Recherche
