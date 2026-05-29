Parfait. Voici le cahier des charges complet, détaillé et structuré selon les standards professionnels. Je vais te fournir un document Markdown que tu peux sauvegarder directement dans ton dossier `docs/`.

```markdown
# 📋 CAHIER DES CHARGES FONCTIONNEL ET TECHNIQUE

## Simulation d'un Système d'Irrigation Intelligente Basé sur un Réseau de Capteurs IoT

---

| **Document** | **Version** | **Date** | **Auteur** | **Statut** |

|-------------|------------|----------|------------|------------|

| CDC-SMA-IRRIG | 1.0 | 2026-05-29 | Ingénierie SMA | Validé |

---

## 📑 TABLE DES MATIÈRES

1. [Introduction et Contexte](#1-introduction-et-contexte)

2. [Objectifs du Projet](#2-objectifs-du-projet)

3. [Parties Prenantes](#3-parties-prenantes)

4. [Spécifications Fonctionnelles](#4-spécifications-fonctionnelles)

5. [Architecture Technique Détaillée](#5-architecture-technique-détaillée)

6. [Modèle de Données Complet](#6-modèle-de-données-complet)

7. [Découpage en Modules et Phases](#7-découpage-en-modules-et-phases)

8. [Interface Utilisateur (IHM)](#8-interface-utilisateur-ihm)

9. [Plan de Tests et Validation](#9-plan-de-tests-et-validation)

10. [Environnement de Développement](#10-environnement-de-développement)

11. [Roadmap et Planning](#11-roadmap-et-planning)

12. [Métriques de Performance (KPI)](#12-métriques-de-performance-kpi)

13. [Maintenance et Évolutions Futures](#13-maintenance-et-évolutions-futures)

14. [Annexes Techniques](#14-annexes-techniques)

---

## 1. INTRODUCTION ET CONTEXTE

### 1.1 Contexte Général

L'agriculture moderne fait face à des défis majeurs :

- **Raréfaction des ressources en eau** (70% de l'eau douce mondiale est utilisée pour l'agriculture)

- **Nécessité d'optimiser les rendements** pour nourrir une population croissante

- **Digitalisation du secteur agricole** (AgriTech, Agriculture 4.0)

L'irrigation intelligente, pilotée par des capteurs IoT (Internet of Things), permet de réduire la consommation d'eau de **30 à 50%** tout en maintenant, voire améliorant, les rendements agricoles.

### 1.2 Problématique

Comment simuler, analyser et optimiser un système d'irrigation autonome utilisant des capteurs IoT avant son déploiement physique coûteux ?

### 1.3 Solution Proposée

Développement d'un **Système Multi-Agents (SMA)** de simulation sous **NetLogo** modélisant :

- Un terrain agricole hétérogène

- Un réseau de capteurs IoT virtuels

- Un moteur de décision intelligent

- Un système d'irrigation de précision

- Des conditions météorologiques dynamiques

---

## 2. OBJECTIFS DU PROJET

### 2.1 Objectif Principal

**Créer une simulation qui observe → analyse → décide → agit automatiquement pour optimiser l'irrigation agricole.**

### 2.2 Objectifs Secondaires (SMART)

| ID | Objectif | Critère de Réussite | Priorité |

|----|----------|-------------------|----------|

| OBJ-01 | Simuler un terrain agricole réaliste avec 3 types de sols | Affichage visuel distinct des zones | 🔴 Haute |

| OBJ-02 | Déployer un réseau de capteurs IoT virtuels | 30+ capteurs opérationnels avec lecture de données | 🔴 Haute |

| OBJ-03 | Implémenter un moteur de décision multi-critères | Décision d'irrigation automatique basée sur des seuils | 🔴 Haute |

| OBJ-04 | Réduire la consommation d'eau de 30% vs arrosage systématique | Métrique WUE (Water Use Efficiency) > 1.5 | 🟠 Moyenne |

| OBJ-05 | Simuler des pannes de capteurs (batterie, transmission) | 10% de capteurs en erreur après 30 jours simulés | 🟠 Moyenne |

| OBJ-06 | Visualiser les données en temps réel via graphiques | 3 moniteurs et 2 graphiques fonctionnels | 🟡 Basse |

| OBJ-07 | Permettre l'interaction utilisateur (sliders, scénarios) | Interface de contrôle complète | 🟡 Basse |

---

## 3. PARTIES PRENANTES

| Rôle | Responsabilités | Compétences Requises |

|------|-----------------|---------------------|

| **Ingénieur SMA** | Conception, développement, tests | NetLogo, modélisation agent, algorithmique |

| **Expert Métier (Agriculteur/Agronome)** | Validation des règles métier, des seuils | Connaissance irrigation, types de sols |

| **Utilisateur Final** | Test d'utilisabilité, retours sur l'interface | Connaissance de base en agriculture |

| **Data Analyst** (futur) | Analyse des KPI, optimisation | Statistiques, Python/R |

---

## 4. SPÉCIFICATIONS FONCTIONNELLES

### 4.1 Fonctionnalités Principales (Use Cases)

#### UC-01 : Initialisation du Monde

- **Acteur** : Utilisateur

- **Déclencheur** : Clic sur bouton `setup`

- **Préconditions** : NetLogo lancé

- **Scénario nominal** :

  1. L'utilisateur clique sur `setup`

  2. Le système crée une grille de patches (100x100 recommandé)

  3. Chaque patch reçoit un type de sol aléatoire (argileux : 20%, sableux : 40%, limoneux : 40%)

  4. L'humidité initiale est fixée à 50% uniformément

  5. Les capteurs IoT (30 unités) sont positionnés aléatoirement

  6. Les irrigateurs (4 unités) sont positionnés en grille 2x2

- **Postconditions** : Monde initialisé et prêt pour la simulation

- **Exceptions** : Si grille > 100x100, avertir de la performance

#### UC-02 : Cycle de Simulation Horaire

- **Acteur** : Système (automatique)

- **Déclencheur** : Boucle `go` (chaque tick = 1 heure simulée)

- **Scénario nominal** :

  1. Mise à jour de la météo (température, pluie, ensoleillement)

  2. Application de l'évaporation naturelle sur tous les patches

  3. Application des précipitations

  4. Chaque capteur lit l'humidité de son patch (avec bruit gaussien ±1.5%)

  5. Les capteurs transmettent leurs données (avec probabilité de succès)

  6. Le moteur de décision collecte les données valides

  7. Le moteur calcule l'humidité moyenne et décide d'irriguer ou non

  8. Les irrigateurs activés arrosent les patches secs dans leur rayon

  9. Mise à jour des métriques et des visualisations

- **Postconditions** : Un cycle de simulation complet exécuté

- **Performances** : Un cycle < 100ms sur grille 100x100

#### UC-03 : Gestion de l'Énergie des Capteurs

- **Acteur** : Système

- **Déclencheur** : Chaque cycle de simulation

- **Scénario** :

  1. Chaque capteur consomme 0.1% de batterie par cycle

  2. Si batterie > 20% : statut "active", transmission à 95%

  3. Si batterie entre 10-20% : statut "low-battery", transmission à 70%

  4. Si batterie < 10% : statut "critical", transmission à 40%

  5. Si batterie = 0% : statut "dead", plus de transmission

- **Postconditions** : États des capteurs mis à jour

#### UC-04 : Décision d'Irrigation Intelligente

- **Acteur** : Moteur de décision

- **Déclencheur** : Fin de la collecte des données capteurs

- **Algorithme** :

  ```

  SI humidité_moyenne < seuil_bas (30%) :

      activation_irrigation = ON

  SINON SI humidité_moyenne > seuil_haut (70%) :

      activation_irrigation = OFF

  SINON :

      activation_irrigation = état_précédent  // Hystérésis anti-clignotement

  ```

- **Optimisation zonée** (phase avancée) :

  - Chaque irrigateur décide indépendamment selon l'humidité de SA zone

### 4.2 Fonctionnalités Secondaires

| ID | Fonctionnalité | Phase | Priorité |

|----|---------------|-------|----------|

| FNC-01 | Curseurs de réglage des seuils | Phase 5 | Haute |

| FNC-02 | Graphique d'évolution de l'humidité | Phase 5 | Moyenne |

| FNC-03 | Graphique de consommation d'eau | Phase 5 | Moyenne |

| FNC-04 | Moniteur de l'état des capteurs | Phase 5 | Basse |

| FNC-05 | Mode scénario (sécheresse, mousson) | Phase 7 | Basse |

| FNC-06 | Export des données en CSV | Phase 7 | Basse |

| FNC-07 | Mode pas à pas (debug) | Phase 6 | Moyenne |

---

## 5. ARCHITECTURE TECHNIQUE DÉTAILLÉE

### 5.1 Diagramme d'Architecture Logicielle
```

┌─────────────────────────────────────────────────────────────────┐

│                    INTERFACE UTILISATEUR (NetLogo UI)            │

│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌───────────────┐  │

│  │ Boutons  │  │ Sliders  │  │Moniteurs │  │  Graphiques   │  │

│  │ setup/go │  │seuils,...│  │ KPI temps│  │ humidité, eau │  │

│  └──────────┘  └──────────┘  │ réel     │  │  conso, récolt│  │

│                               └──────────┘  └───────────────┘  │

└─────────────────────────────────────────────────────────────────┘

                                  │

                                  ▼

┌─────────────────────────────────────────────────────────────────┐

│               MODULE ORCHESTRATEUR (OBSERVER - go)              │

│  ┌───────────────────────────────────────────────────────┐     │

│  │  update-weather → apply-natural-effects →             │     │

│  │  sense-environment → make-decision →                  │     │

│  │  apply-irrigation → update-metrics →                  │     │

│  │  update-visualization                                 │     │

│  └───────────────────────────────────────────────────────┘     │

└─────────────────────────────────────────────────────────────────┘

         │              │                │                │

         ▼              ▼                ▼                ▼

┌────────────┐ ┌────────────┐ ┌────────────┐ ┌────────────────┐

│  MODULE    │ │  MODULE    │ │  MODULE    │ │    MODULE      │

│ ENVIRONNEM.│ │ CAPTEURS   │ │ DÉCISION   │ │  IRRIGATION    │

│            │ │            │ │            │ │                │

│ - Patches  │ │ - Turtles  │ │ - Observer │ │ - Turtles      │

│ - Météo    │ │ - Sensor   │ │ - Logique  │ │ - Irrigator    │

│ - Sols     │ │ - Batterie │ │ - Seuils   │ │ - Rayon        │

│ - Plantes  │ │ - Bruit    │ │ - Zones    │ │ - Débit        │

└────────────┘ └────────────┘ └────────────┘ └────────────────┘

         │              │                │                │

         └──────────────┴────────────────┴────────────────┘

                                  │

                                  ▼

┌─────────────────────────────────────────────────────────────────┐

│               MODULE ANALYSE & PERFORMANCE                      │

│  - WUE (Water Use Efficiency)                                   │

│  - Consommation totale                                          │

│  - Rendement des cultures                                       │

│  - Temps de stress hydrique                                     │

└─────────────────────────────────────────────────────────────────┘

```
### 5.2 Flux de Données (Sequence Diagram Simplifié)
```

Environnement  →  Capteurs  →  Décision  →  Irrigation  →  Environnement

    (Météo)        (Lecture)    (Analyse)     (Action)        (Impact)

       │               │            │             │               │

       │   ┌───────────┘            │             │               │

       │   │  données bruitées      │             │               │

       │   └────────────────────────►             │               │

       │               │            │             │               │

       │               │   ┌────────┘             │               │

       │               │   │ commande ON/OFF      │               │

       │               │   └─────────────────────►│               │

       │               │            │             │               │

       │               │            │   ┌─────────┘               │

       │               │            │   │ eau distribuée           │

       └───────────────┴────────────┴───┴─────────────────────────►│

                                                                   │

                                              ◄─── boucle fermée ──┘

```
### 5.3 Architecture des Agents

#### Agent "Observer" (Contrôleur Global)

- **Rôle** : Orchestrateur, analyste central

- **Variables** : `sim-day`, `sim-hour`, KPI globaux, seuils de décision

- **Comportements** :

  - `update-weather()` : Génère les conditions météo

  - `make-decision()` : Analyse les données et décide

  - `update-metrics()` : Calcule les KPI

  - `update-visualization()` : Rafraîchit l'affichage

#### Agent "Patch" (Cellule de Terrain)

- **Rôle** : Unité de sol cultivable

- **Variables** : `soil-moisture`, `soil-type`, `fertility`, `crop-health`

- **Comportements** :

  - `apply-natural-effects()` : Subit l'évaporation, reçoit la pluie

  - `receive-irrigation()` : Reçoit l'eau d'un irrigateur

  - `grow-crop()` : Fait croître la plante selon l'humidité

#### Agent "Sensor" (Capteur IoT)

- **Rôle** : Mesure et transmet les données locales

- **Variables** : `sensed-moisture`, `sensed-temp`, `battery`, `status`

- **Comportements** :

  - `sense-environment()` : Lit les données du patch sous-jacent

  - `add-noise()` : Ajoute un bruit gaussien aux mesures

  - `update-battery()` : Consomme de l'énergie

  - `transmit-data()` : Envoie les données (avec probabilité)

#### Agent "Irrigator" (Actionneur)

- **Rôle** : Distribue l'eau selon la décision

- **Variables** : `is-on`, `flow-rate`, `radius`

- **Comportements** :

  - `check-status()` : Reçoit l'ordre du moteur de décision

  - `irrigate-zone()` : Arrose les patches secs dans son rayon

---

## 6. MODÈLE DE DONNÉES COMPLET

### 6.1 Variables Globales (Observer)

```netlogo

globals [

  ;; ---------- TEMPS ----------

  sim-day                       ; Jour simulé (0..365)

  sim-hour                      ; Heure simulée (0..23)

  ;; ---------- MÉTÉO ----------

  current-temperature           ; °C (min: -5, max: 45)

  current-rainfall              ; mm/h (min: 0, max: 50)

  current-sunlight              ; Intensité (0.0 à 1.0)

  season                        ; "spring" | "summer" | "autumn" | "winter"

  ;; ---------- DÉCISION ----------

  moisture-threshold-low        ; Seuil bas déclenchement irrigation (défaut: 30%)

  moisture-threshold-high       ; Seuil haut arrêt irrigation (défaut: 70%)

  global-irrigation-order       ; booléen : décision ON/OFF

  ;; ---------- KPI ----------

  total-water-consumed          ; Litres (ou unités de volume)

  total-crop-yield              ; Unités de récolte

  total-evaporated              ; Litres évaporés

  water-use-efficiency          ; Rendement / Eau consommée

  avg-soil-moisture             ; Humidité moyenne globale

  stress-time                   ; Heures passées sous le seuil bas

]
```

### 6.2 Variables des Patches (Cellules de Terrain)

```netlogo
patches-own [

  ;; ---------- SOL ----------

  soil-type                     ; "clay" | "sandy" | "loam"

  soil-moisture                 ; 0% à 100%

  soil-temperature              ; Température locale du sol

  water-retention-rate          ; Dépend du type de sol

  evaporation-multiplier        ; Facteur d'évaporation selon le sol

  ;; ---------- CULTURE ----------

  crop-type                     ; "wheat" | "corn" | "rice" (Phase 7)

  crop-growth-stage             ; 0 (semis) à 100 (récolte)

  crop-health                   ; 0 (mort) à 100 (optimal)

  root-depth                    ; Profondeur racinaire (affecte l'accès à l'eau)

  ;; ---------- IRRIGATION ----------

  is-irrigated                  ; booléen : reçoit de l'eau ce cycle

  water-received                ; Quantité d'eau reçue ce cycle

]
```

### 6.3 Variables des Turtles (Capteurs)

```netlogo
breed [sensors sensor]

sensors-own [

  ;; ---------- IDENTITÉ ----------

  sensor-id                     ; Identifiant unique (1..N)

  deployment-zone               ; Zone géographique (1, 2, 3, 4)

  ;; ---------- MESURES ----------

  sensed-moisture               ; Humidité mesurée (entachée d'erreur)

  sensed-temperature            ; Température mesurée

  raw-moisture                  ; Valeur réelle avant bruit (debug)

  ;; ---------- ÉNERGIE ----------

  battery-level                 ; 0% à 100%

  battery-consumption-rate      ; Consommation par cycle

  charging-mode                 ; "solar" | "battery" | "hybrid"

  ;; ---------- COMMUNICATION ----------

  transmission-probability      ; Probabilité de succès d'envoi

  protocol                      ; "LoRa" | "WiFi" | "ZigBee" (Phase 7)

  latency                       ; Délai de transmission en ticks

  ;; ---------- ÉTAT ----------

  status                        ; "active" | "low-battery" | "faulty" | "dead"

  fault-type                    ; "none" | "drift" | "stuck" | "noise"

  last-maintenance              ; Jour de la dernière maintenance

]
```

### 6.4 Variables des Turtles (Irrigateurs)

```netlogo
breed [irrigators irrigator]

irrigators-own [

  ;; ---------- IDENTITÉ ----------

  irrigator-id                  ; Identifiant unique

  zone-id                       ; Zone d'irrigation attribuée

  ;; ---------- ÉTAT ----------

  is-active                     ; booléen : en fonctionnement

  is-on                         ; booléen : arrose actuellement

  mode                          ; "automatic" | "manual" | "scheduled"

  ;; ---------- CARACTÉRISTIQUES ----------

  flow-rate                     ; Litres/heure

  coverage-radius               ; Rayon d'action en patches

  pressure                      ; Pression de l'eau

  ;; ---------- COMPTABILITÉ ----------

  water-dispensed               ; Total eau distribuée par cet irrigateur

  active-time                   ; Temps total d'activation

]
```

---

## 7. DÉCOUPAGE EN MODULES ET PHASES

### 7.1 Vue d'Ensemble des Phases

```
Phase 1 (2j)     Phase 2 (3j)     Phase 3 (2j)     Phase 4 (2j)

[Environnement] → [Capteurs]    → [Décision]     → [Irrigation]

      │                 │               │                │

      └─────────┬───────┴───────┬───────┴────────┬───────┘

                │               │                │

           Phase 5 (3j)    Phase 6 (2j)    Phase 7 (5j+)

           [Interface]     [Calibration]   [Avancé & IA]
```

### 7.2 Détail des Phases

#### 🔴 PHASE 1 : Environnement & Météo (2 jours)

**Objectif** : Terrain agricole dynamique avec météo basique

**User Stories** :

- US-1.1 : En tant qu'utilisateur, je veux voir un terrain avec différents types de sols

- US-1.2 : En tant qu'utilisateur, je veux voir l'humidité évoluer avec la météo

**Tâches Techniques** :

| ID | Tâche | Priorité | Durée | Dépendances |

|----|-------|----------|-------|-------------|

| T1.1 | Créer la grille de patches avec `soil-type` | Haute | 2h | - |

| T1.2 | Implémenter `update-weather` (pluie, soleil, température) | Haute | 3h | - |

| T1.3 | Implémenter `apply-natural-effects` avec évaporation | Haute | 3h | T1.1 |

| T1.4 | Créer la visualisation `pcolor` basée sur l'humidité | Haute | 2h | T1.3 |

| T1.5 | Ajouter la contrainte 0-100% sur l'humidité | Moyenne | 1h | T1.3 |

| T1.6 | Tests et validation de la phase | Haute | 2h | Toutes |

**Critères d'Acceptation** :

- [ ] 3 types de sols visuellement distincts

- [ ] L'humidité change à chaque tick

- [ ] Les zones sableuses s'assèchent plus vite que les argileuses

- [ ] La pluie augmente l'humidité uniformément

- [ ] Les valeurs restent dans [0, 100]

**Livrable** : Fichier `.nlogo` avec un monde vivant

---

#### 🟡 PHASE 2 : Réseau de Capteurs IoT (3 jours)

**Objectif** : Capteurs virtuels avec lecture, bruit et batterie

**User Stories** :

- US-2.1 : En tant qu'utilisateur, je veux voir les capteurs déployés sur le terrain

- US-2.2 : En tant qu'utilisateur, je veux voir l'état de batterie de chaque capteur

**Tâches Techniques** :

| ID | Tâche | Priorité | Durée | Dépendances |

|----|-------|----------|-------|-------------|

| T2.1 | Créer le breed `sensors` avec initialisation | Haute | 2h | Phase 1 |

| T2.2 | Implémenter `sense-environment()` avec bruit gaussien | Haute | 4h | T2.1 |

| T2.3 | Implémenter le système de batterie et statuts | Haute | 3h | T2.1 |

| T2.4 | Implémenter la probabilité de transmission | Moyenne | 3h | T2.1 |

| T2.5 | Créer la visualisation des capteurs (forme/couleur) | Haute | 2h | T2.1 |

| T2.6 | Ajouter un moniteur d'état des capteurs | Moyenne | 2h | T2.3 |

| T2.7 | Tests de robustesse (bruit, pannes) | Haute | 3h | Toutes |

**Critères d'Acceptation** :

- [ ] 30 capteurs répartis aléatoirement

- [ ] Lecture avec erreur gaussienne (±1.5%)

- [ ] La batterie diminue de 0.1% par tick

- [ ] Changement de statut à 20% et 10% de batterie

- [ ] Probabilité de transmission : 95% (actif), 70% (low), 40% (critical)

- [ ] Couleur du capteur = f(statut) : vert (actif), orange (low), rouge (critical), gris (dead)

**Livrable** : Capteurs fonctionnels avec visualisation

---

#### 🟠 PHASE 3 : Moteur de Décision (2 jours)

**Objectif** : Logique intelligente avec hystérésis

**User Stories** :

- US-3.1 : En tant que système, je veux décider d'arroser selon des seuils

- US-3.2 : En tant qu'utilisateur, je veux pouvoir modifier les seuils

**Tâches Techniques** :

| ID | Tâche | Priorité | Durée | Dépendances |

|----|-------|----------|-------|-------------|

| T3.1 | Implémenter la collecte des données capteurs valides | Haute | 2h | Phase 2 |

| T3.2 | Calculer l'humidité moyenne globale | Haute | 1h | T3.1 |

| T3.3 | Implémenter la logique à seuils avec hystérésis | Haute | 4h | T3.2 |

| T3.4 | Ajouter les variables globales de seuils | Moyenne | 1h | T3.3 |

| T3.5 | Créer les sliders de réglage des seuils | Moyenne | 2h | T3.4 |

| T3.6 | Tests de la décision (scénarios sec/humide) | Haute | 3h | Toutes |

**Critères d'Acceptation** :

- [ ] Décision ON quand humidité < 30%

- [ ] Décision OFF quand humidité > 70%

- [ ] Pas de clignotement ON/OFF entre 30-70% (hystérésis)

- [ ] Sliders fonctionnels pour modifier les seuils en temps réel

- [ ] La décision ignore les capteurs "dead"

**Livrable** : Système de décision intelligent

---

#### 🔵 PHASE 4 : Système d'Irrigation (2 jours)

**Objectif** : Actionneurs avec irrigation zonée

**User Stories** :

- US-4.1 : En tant qu'utilisateur, je veux voir l'irrigation en action

- US-4.2 : En tant que système, je veux n'arroser que les zones sèches

**Tâches Techniques** :

| ID | Tâche | Priorité | Durée | Dépendances |

|----|-------|----------|-------|-------------|

| T4.1 | Créer le breed `irrigators` (4 unités en grille 2x2) | Haute | 2h | Phase 1 |

| T4.2 | Implémenter la zone d'effet (`in-radius`) | Haute | 3h | T4.1 |

| T4.3 | Implémenter l'arrosage conditionnel (patches secs) | Haute | 3h | T4.2, Phase 3 |

| T4.4 | Mettre à jour `total-water-consumed` | Moyenne | 1h | T4.3 |

| T4.5 | Visualisation de l'irrigation active | Moyenne | 2h | T4.1 |

| T4.6 | Tests de couverture et d'économie d'eau | Haute | 2h | Toutes |

**Critères d'Acceptation** :

- [ ] 4 irrigateurs positionnés en grille

- [ ] Arrosage uniquement dans le rayon de couverture

- [ ] Seuls les patches sous le seuil bas sont arrosés

- [ ] L'eau est ajoutée proportionnellement au déficit

- [ ] `total-water-consumed` s'incrémente correctement

**Livrable** : Boucle fermée irrigation complète

---

#### 🟢 PHASE 5 : Interface Utilisateur (3 jours)

**Objectif** : IHM complète et ergonomique

**User Stories** :

- US-5.1 : En tant qu'utilisateur, je veux des graphiques en temps réel

- US-5.2 : En tant qu'utilisateur, je veux ajuster les paramètres

**Tâches Techniques** :

| ID | Tâche | Priorité | Durée | Dépendances |

|----|-------|----------|-------|-------------|

| T5.1 | Créer le graphique d'humidité moyenne | Haute | 2h | Phase 4 |

| T5.2 | Créer le graphique de consommation d'eau | Haute | 2h | Phase 4 |

| T5.3 | Ajouter les moniteurs numériques (KPI) | Haute | 2h | Phase 4 |

| T5.4 | Regrouper les contrôles (setup, go, sliders) | Moyenne | 3h | T5.1-5.3 |

| T5.5 | Ajouter un switch pour le mode debug | Basse | 2h | - |

| T5.6 | Créer une légende des couleurs | Basse | 1h | - |

| T5.7 | Tests d'utilisabilité | Haute | 3h | Toutes |

**Critères d'Acceptation** :

- [ ] 2 graphiques : humidité et consommation d'eau

- [ ] 3 moniteurs : jour, eau totale, WUE

- [ ] Sliders pour : seuil bas, seuil haut, débit irrigation

- [ ] Mode debug affichant les données brutes des capteurs

**Livrable** : Interface utilisateur complète

---

#### 🔵 PHASE 6 : Calibration & Optimisation (2 jours)

**Objectif** : Ajustement des paramètres pour un comportement réaliste

**Tâches Techniques** :

| ID | Tâche | Priorité | Durée | Dépendances |

|----|-------|----------|-------|-------------|

| T6.1 | Calibrer les taux d'évaporation par type de sol | Haute | 3h | Phase 4 |

| T6.2 | Ajuster les paramètres météo pour des saisons | Moyenne | 3h | Phase 1 |

| T6.3 | Optimiser la consommation de batterie | Moyenne | 2h | Phase 2 |

| T6.4 | Benchmarks de performance (ticks/seconde) | Haute | 3h | Toutes |

| T6.5 | Tests de longue durée (365 jours simulés) | Haute | 4h | Toutes |

**Critères d'Acceptation** :

- [ ] Simulation stable sur 8760 ticks (1 an)

- [ ] Pas de fuite mémoire détectée

- [ ] WUE > 1.5 (30% d'économie d'eau vs arrosage continu)

- [ ] Les capteurs ont une durée de vie réaliste (30-60 jours)

**Livrable** : Système calibré et optimisé

---

#### 🟣 PHASE 7 : Fonctionnalités Avancées (Optionnel, 5+ jours)

**Tâches Techniques** :

| ID | Tâche | Priorité | Durée | Dépendances |

|----|-------|----------|-------|-------------|

| T7.1 | Ajouter la croissance des cultures | Basse | 4h | Phase 4 |

| T7.2 | Implémenter des algorithmes de décision avancés | Basse | 8h | Phase 3 |

| T7.3 | Ajouter des pannes de capteurs simulées | Basse | 3h | Phase 2 |

| T7.4 | Créer un mode scénario (sécheresse, mousson) | Basse | 4h | Phase 1 |

| T7.5 | Implémenter l'export CSV des données | Basse | 3h | Phase 5 |

| T7.6 | Ajouter une logique de maintenance prédictive | Basse | 8h | Phase 3 |

---

## 8. INTERFACE UTILISATEUR (IHM)

### 8.1 Disposition de l'Interface NetLogo

```
┌────────────────────────────────────────────────────────────┐

│  [BARRE D'OUTILS NETLOGO - FICHIER, ÉDITION, OUTILS...]    │

├─────────────┬──────────────────────┬───────────────────────┤

│  CONTRÔLES  │   MONDE (VIEW)       │   GRAPHIQUES & KPI   │

│             │                      │                       │

│ [setup]     │  ┌────────────────┐  │  Humidité Moyenne     │

│ [go]        │  │                │  │  ┌──────────────────┐ │

│ [reset]     │  │   TERRAIN      │  │  │  /\/\/\/\/\      │ │

│             │  │   AGRICOLE     │  │  │ /          \     │ │

│ seuil_bas   │  │   100x100      │  │  └──────────────────┘ │

│ ├───○───┤   │  │                │  │                       │

│ 30          │  │  Capteurs ●    │  │  Consommation Eau     │

│             │  │  Irrigateurs ▲│  │  ┌──────────────────┐ │

│ seuil_haut  │  │                │  │  │       ╱╲         │ │

│ ├───○───┤   │  │                │  │  │      ╱  ╲        │ │

│ 70          │  │                │  │  └──────────────────┘ │

│             │  └────────────────┘  │                       │

│ débit       │                      │  Moniteurs:           │

│ ├───○───┤   │                      │  Jour: 245            │

│ 5           │                      │  Eau: 12,450 L       │

│             │                      │  WUE: 1.8            │

│ mode_debug  │                      │                       │

│ [ON/OFF]    │                      │  Légende:             │

│             │                      │  ██ Sec               │

│             │                      │  ██ Humide            │

└─────────────┴──────────────────────┴───────────────────────┘
```

### 8.2 Éléments de l'Interface

| Élément | Type NetLogo | Variable Associée | Min | Max | Défaut |

|---------|-------------|-------------------|-----|-----|--------|

| `setup` | Bouton | - | - | - | - |

| `go` | Bouton (forever) | - | - | - | - |

| `reset` | Bouton | - | - | - | - |

| `seuil-bas` | Slider | `moisture-threshold-low` | 10 | 50 | 30 |

| `seuil-haut` | Slider | `moisture-threshold-high` | 50 | 90 | 70 |

| `debit` | Slider | `flow-rate` | 1 | 10 | 5 |

| `nb-capteurs` | Slider | (setup) | 10 | 100 | 30 |

| `mode-debug` | Switch | `debug-mode` | - | - | OFF |

| `Humidité Moyenne` | Plot | `avg-soil-moisture` | 0 | 100 | - |

| `Consommation Eau` | Plot | `total-water-consumed` | 0 | auto | - |

| `Jour Simulé` | Monitor | `sim-day` | - | - | - |

| `Eau Totale` | Monitor | `total-water-consumed` | - | - | - |

| `WUE` | Monitor | `water-use-efficiency` | - | - | - |

---

## 9. PLAN DE TESTS ET VALIDATION

### 9.1 Stratégie de Tests

```
Niveau 1: Tests Unitaires (par procédure)

    ↓

Niveau 2: Tests d'Intégration (par phase)

    ↓

Niveau 3: Tests de Scénario (bout en bout)

    ↓

Niveau 4: Tests de Performance & Robustesse
```

### 9.2 Cas de Tests par Phase

#### Tests Phase 1 - Environnement

| ID Test | Description | Entrée | Résultat Attendu |

|---------|-------------|--------|------------------|

| UT1.1 | Initialisation des patches | `setup` | 10000 patches, 3 types de sols distincts |

| UT1.2 | Évaporation différentielle | Sol argileux vs sableux | Sableux perd l'eau 3x plus vite |

| UT1.3 | Contrainte humidité | Pluie > 100% | Plafonnement à 100% |

| UT1.4 | Pluie aléatoire | 1000 ticks | Distribution de pluie crédible |

#### Tests Phase 2 - Capteurs

| ID Test | Description | Entrée | Résultat Attendu |

|---------|-------------|--------|------------------|

| UT2.1 | Bruit gaussien | Humidité réelle 50% | Mesure 50% ± 1.5% sur 1000 échantillons |

| UT2.2 | Décharge batterie | 1000 ticks | Batterie diminuée de 10% |

| UT2.3 | Changement statut | Batterie = 19% | Statut passe à "low-battery" |

| UT2.4 | Capteur mort | Batterie = 0% | Plus de transmission |

#### Tests Phase 3 - Décision

| ID Test | Description | Entrée | Résultat Attendu |

|---------|-------------|--------|------------------|

| UT3.1 | Déclenchement seuil bas | Humidité = 29% | Décision = ON |

| UT3.2 | Arrêt seuil haut | Humidité = 71% | Décision = OFF |

| UT3.3 | Hystérésis | Humidité = 50% (entre seuils) | Décision = état précédent |

| UT3.4 | Capteurs morts ignorés | 50% capteurs morts | Décision basée sur capteurs valides |

#### Tests Phase 4 - Irrigation

| ID Test | Description | Entrée | Résultat Attendu |

|---------|-------------|--------|------------------|

| UT4.1 | Zone d'effet | Irrigateur en (25,25) | Patches à distance ≤ radius affectés |

| UT4.2 | Arrosage conditionnel | Patches humides dans la zone | Non arrosés |

| UT4.3 | Comptage eau | 10 ticks d'arrosage | `total-water-consumed` correct |

### 9.3 Tests de Scénario Globaux

| ID Scénario | Description | Durée | Critères de Succès |

|-------------|-------------|-------|-------------------|

| SC1 | 30 jours sans pluie | 720 ticks | Irrigation maintient humidité > 30% |

| SC2 | Fortes pluies continues | 240 ticks | Irrigation ne se déclenche pas |

| SC3 | Panne 50% capteurs | 500 ticks | Système dégradé mais fonctionnel |

| SC4 | 1 année complète | 8760 ticks | Stable, pas de crash, KPI cohérents |

---

## 10. ENVIRONNEMENT DE DÉVELOPPEMENT

### 10.1 Configuration Requise

| Composant | Spécification Minimale | Recommandé |

|-----------|----------------------|------------|

| **OS** | Ubuntu 20.04+ | Ubuntu 22.04 LTS |

| **RAM** | 4 Go | 8 Go |

| **Processeur** | 2 cœurs, 2 GHz | 4 cœurs, 3 GHz |

| **Java** | OpenJDK 11 | OpenJDK 17 |

| **NetLogo** | 6.3.0 | 6.4.0 |

| **Espace disque** | 500 Mo | 2 Go |

### 10.2 Installation (Ubuntu)

```bash
# Étape 1: Mise à jour du système

sudo apt update && sudo apt upgrade -y

# Étape 2: Installation de Java

sudo apt install openjdk-17-jdk -y

java -version  # Vérification

# Étape 3: Téléchargement de NetLogo

wget https://ccl.northwestern.edu/netlogo/6.4.0/NetLogo-6.4.0-64.tgz

# Étape 4: Extraction et installation

tar -xvzf NetLogo-6.4.0-64.tgz

sudo mv NetLogo-6.4.0 /opt/NetLogo-6.4.0

# Étape 5: Alias (optionnel mais recommandé)

echo "alias netlogo='/opt/NetLogo-6.4.0/NetLogo'" >> ~/.bashrc

source ~/.bashrc

# Étape 6: Installation de VSCode (éditeur recommandé)

sudo snap install code --classic

# Étape 7: Installation de Git

sudo apt install git -y

git --version
```

### 10.3 Structure des Fichiers du Projet

```
smart-irrigation-sma/

│

├── src/

│   └── smart_irrigation.nlogo          # Fichier principal NetLogo

│

├── docs/

│   ├── 01-cahier-des-charges.md        # Ce document

│   ├── 02-architecture-detaillee.md     # Diagrammes et flux

│   ├── 03-guide-utilisation.md         # Manuel utilisateur

│   ├── 04-rapport-analyse.md           # Analyse des résultats

│   └── 05-journal-developpement.md     # Log des décisions techniques

│

├── tests/

│   ├── test-cases.md                   # Cas de tests détaillés

│   ├── test-results-phase1.md          # Résultats phase 1

│   └── test-results-phase2.md          # Résultats phase 2

│

├── data/

│   ├── exports/                        # Données CSV exportées

│   └── scenarios/                      # Fichiers de scénarios

│

├── assets/

│   ├── screenshots/                    # Captures d'écran

│   └── diagrams/                       # Diagrammes (PlantUML, Draw.io)

│

├── README.md                           # Présentation du projet

├── .gitignore                          # Fichiers exclus du versioning

└── LICENSE                             # MIT License
```

### 10.4 Fichier `.gitignore` Recommandé

```gitignore
# NetLogo

*.log

*.tmp

log/

# Fichiers système

.DS_Store

Thumbs.db

# IDE

.vscode/

.idea/

*.swp

*.swo

# Exports de données

data/exports/*.csv

data/exports/*.xlsx

# Archives

*.zip

*.tar.gz
```

---

## 11. ROADMAP ET PLANNING

### 11.1 Planning Global

```
Semaine 1: Phase 1 (Environnement) + Phase 2 (Capteurs)

Semaine 2: Phase 3 (Décision) + Phase 4 (Irrigation)

Semaine 3: Phase 5 (Interface) + Phase 6 (Calibration)

Semaine 4: Phase 7 (Avancé) + Documentation + Soutenance
```

### 11.2 Diagramme de Gantt Simplifié

```
Tâche                    | S1 | S2 | S3 | S4 |

─────────────────────────┼────┼────┼────┼────┤

Phase 1: Environnement   |████|    |    |    |

Phase 2: Capteurs        |████|██  |    |    |

Phase 3: Décision        |    |████|    |    |

Phase 4: Irrigation      |    |████|    |    |

Phase 5: Interface       |    |    |████|    |

Phase 6: Calibration     |    |    |████|    |

Phase 7: Avancé          |    |    |    |████|

Documentation            |    |    |    |████|

Tests finaux             |    |    |    |████|
```

### 11.3 Jalons (Milestones)

| Jalon | Date Cible | Livrable | Critère de Validation |

|-------|------------|----------|----------------------|

| M1: Fin Phase 2 | Jour 5 | Capteurs fonctionnels | Test de lecture avec bruit OK |

| M2: Fin Phase 4 | Jour 10 | Boucle irrigation fermée | Arrosage automatique fonctionnel |

| M3: Fin Phase 6 | Jour 15 | Interface complète calibrée | Simulation 1 an stable |

| M4: Version Finale | Jour 20 | Projet complet + doc | Revue de code + démo |

---

## 12. MÉTRIQUES DE PERFORMANCE (KPI)

### 12.1 Indicateurs de la Simulation

| KPI | Formule | Unité | Cible | Interprétation |

|-----|---------|-------|-------|----------------|

| **WUE (Water Use Efficiency)** | `rendement / eau_consommée` | kg/m³ | > 1.5 | Productivité de l'eau |

| **Eau économisée** | `(eau_systématique - eau_intelligent) / eau_systématique * 100` | % | > 30% | Économie vs arrosage continu |

| **Temps de stress hydrique** | `Σ(heures où humidité < seuil_bas)` | heures | < 10% du temps | Santé des cultures |

| **Couverture d'irrigation** | `patches_arrosés / patches_secs * 100` | % | > 95% | Efficacité de couverture |

| **Fiabilité réseau** | `transmissions_réussies / transmissions_tentées * 100` | % | > 85% | Qualité du réseau IoT |

| **Durée de vie capteurs** | `moyenne(ticks jusqu'à statut "dead")` | jours | 30-60 | Autonomie énergétique |

### 12.2 Indicateurs Techniques

| Métrique | Cible | Méthode de Mesure |

|----------|-------|-------------------|

| **Temps d'exécution/tick** | < 100ms | `timer` NetLogo |

| **Utilisation mémoire** | < 500 Mo | Moniteur système |

| **Taille du code** | < 2000 lignes | `wc -l` |

| **Couverture de tests** | > 80% des procédures | Checklist manuelle |

---

## 13. MAINTENANCE ET ÉVOLUTIONS FUTURES

### 13.1 Plan de Maintenance

| Tâche | Fréquence | Responsable |

|-------|-----------|-------------|

| Mise à jour NetLogo | Trimestrielle | Développeur |

| Revue de code | Après chaque phase | Ingénieur SMA |

| Sauvegarde Git | Quotidienne (push) | Développeur |

| Validation des seuils métier | Mensuelle | Expert agronome |

### 13.2 Évolutions Planifiées (Roadmap Future)

#### V2.0 : Connectivité Réelle

- Connexion à des API météo réelles (OpenWeatherMap)

- Base de données pour les historiques (SQLite/PostgreSQL)

- Dashboard web avec Node.js + Express

#### V3.0 : Intelligence Artificielle

- Algorithme de décision par logique floue

- Apprentissage par renforcement (Q-Learning) pour optimiser l'irrigation

- Prédiction des besoins en eau par régression

#### V4.0 : Couplage Physique

- Interface avec Arduino/ESP32

- Capteurs et actionneurs réels

- Protocole MQTT pour l'IoT

#### V5.0 : Industrialisation

- Application mobile Flutter

- Multi-fermes, multi-utilisateurs

- Déploiement cloud (AWS/Azure)

### 13.3 Dette Technique Acceptée

| Élément | Raison | Plan de Résolution |

|---------|--------|-------------------|

| Calcul simplifié de l'évaporation | Priorité à la démonstration du SMA | V2.0 : modèle Penman-Monteith |

| Distribution uniforme des capteurs | Simplicité initiale | V2.0 : placement optimisé |

| Décision globale, non zonée | Architecture initiale | V3.0 : décision par zone |

---

## 14. ANNEXES TECHNIQUES

### 14.1 Glossaire

| Terme | Définition |

|-------|------------|

| **SMA** | Système Multi-Agents : paradigme de modélisation avec agents autonomes |

| **IoT** | Internet of Things : objets connectés communicants |

| **Patch** | Cellule de terrain dans NetLogo (environnement) |

| **Turtle** | Agent mobile dans NetLogo (capteurs, irrigateurs) |

| **Observer** | Agent global dans NetLogo (contrôleur, analyste) |

| **WUE** | Water Use Efficiency : productivité de l'eau |

| **Hystérésis** | Dépendance de l'état à l'histoire, évite les oscillations |

| **KPI** | Key Performance Indicator : indicateur de performance |

### 14.2 Bibliographie et Références

- Wilensky, U. (1999). NetLogo. Center for Connected Learning, Northwestern University.

- Allen, R.G. et al. (1998). "Crop evapotranspiration - FAO Irrigation and Drainage Paper 56"

- Ferber, J. (1999). "Multi-Agent Systems: An Introduction to Distributed Artificial Intelligence"

- NetLogo User Manual v6.4.0 - [https://ccl.northwestern.edu/netlogo/docs/](https://ccl.northwestern.edu/netlogo/docs/)

### 14.3 Procédures NetLogo Types

```netlogo
;; Template de procédure d'initialisation

to setup-<module>

  ;; 1. Nettoyage

  ;; 2. Création des agents

  ;; 3. Configuration initiale

  ;; 4. Vérification post-conditions

end

;; Template de procédure de mise à jour

to update-<module>

  ask <agents> [

    ;; 1. Lecture de l'environnement

    ;; 2. Calcul

    ;; 3. Mise à jour de l'état

    ;; 4. Effet sur l'environnement

  ]

end
```

### 14.4 Commandes Utiles pour le Développement

```bash
# Lancer NetLogo depuis le terminal

netlogo

# Ouvrir directement un fichier .nlogo

netlogo src/smart_irrigation.nlogo

# Compter les lignes de code

find src/ -name "*.nlogo" | xargs wc -l

# Sauvegarder une version avec Git

git add .

git commit -m "Phase X terminée: [description]"

git push origin main

# Créer une branche pour une nouvelle fonctionnalité

git checkout -b feature/nom-fonctionnalité
```

---

## ✅ VALIDATION DU CAHIER DES CHARGES

| Rôle | Nom | Date | Signature |

|------|-----|------|-----------|

| **Ingénieur SMA** | [À compléter] | 2026-05-29 | [Signé] |

| **Expert Métier** | [À compléter] | [Date] | [Signé] |

| **Commanditaire** | [À compléter] | [Date] | [Signé] |

---

## 📌 POINTS CLÉS À RETENIR

1. ✅ **Approche incrémentale** : Chaque phase est testable et livrable indépendamment

2. ✅ **Architecture modulaire** : Séparation stricte Environnement / Capteurs / Décision / Action

3. ✅ **Boucle fermée** : Le système s'auto-régule (feedback system)

4. ✅ **Métriques claires** : WUE, économie d'eau, temps de stress

5. ✅ **Évolutif** : L'architecture permet l'ajout d'IA, de connectivité réelle

---

**📄 Document généré le 2026-05-29 - Version 1.0**

**🔒 Classification : Usage interne - Projet Académique/Recherche**

```

---

## 🎯 RÉSUMÉ POUR L'EXÉCUTION

Ce cahier des charges est ta **boussole** pour tout le projet. Voici comment l'utiliser efficacement :

1. **Sauvegarde-le** dans `smart-irrigation-sma/docs/01-cahier-des-charges.md`

2. **Imprime la section 7** (Découpage en Modules et Phases) et garde-la près de toi

3. **Coche chaque critère d'acceptation** au fur et à mesure

4. **Utilise la section 12** (KPI) pour valider que ton système est performant

**Ta prochaine action immédiate :**

- [ ] Sauvegarder ce document

- [ ] Créer la structure de dossiers (section 10.3)

- [ ] Initialiser Git (`git init && git add . && git commit -m "Initial commit avec CDC"`)

- [ ] 
