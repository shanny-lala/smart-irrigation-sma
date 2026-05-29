;;==============================================================================
;; SIMULATION SMA — SYSTÈME D'IRRIGATION INTELLIGENTE BASÉ SUR DES CAPTEURS IoT
;; Fichier : smart_irrigation.nlogo
;; Version : 1.0
;; Date    : 2026-05-29
;; Auteur  : Ingénierie SMA
;;==============================================================================

;;==============================================================================
;; SECTION 1 : DÉCLARATION DES TYPES D'AGENTS (Breeds)
;;==============================================================================

breed [sensors sensor]       ;; Capteurs IoT
breed [irrigators irrigator] ;; Actionneurs d'irrigation

;;==============================================================================
;; SECTION 2 : VARIABLES GLOBALES (Observer)
;;==============================================================================

globals [
  ;; --- TEMPS ---
  sim-day                    ;; Jour simulé (0..365)
  sim-hour                   ;; Heure simulée (0..23)

  ;; --- MÉTÉO ---
  current-temperature        ;; °C
  current-rainfall           ;; mm/h
  current-sunlight           ;; Intensité [0.0 à 1.0]
  season                     ;; "spring" | "summer" | "autumn" | "winter"

  ;; --- DÉCISION ---
  global-irrigation-order    ;; booléen : décision ON/OFF d'irrigation

  ;; --- KPI ---
  total-water-consumed       ;; Litres distribués
  total-crop-yield           ;; Unités de récolte
  total-evaporated           ;; Litres évaporés
  water-use-efficiency       ;; WUE = rendement / eau consommée
  avg-soil-moisture          ;; Humidité moyenne globale en %
  stress-time                ;; Heures passées sous le seuil bas
]
;; Note: debug-mode est géré automatiquement par le widget SWITCH de l'interface

;;==============================================================================
;; SECTION 3 : VARIABLES DES PATCHES (Cellules de terrain)
;;==============================================================================

patches-own [
  ;; --- SOL ---
  soil-type                  ;; "clay" | "sandy" | "loam"
  soil-moisture              ;; 0 à 100 (%)
  soil-temperature           ;; Température locale du sol (°C)
  water-retention-rate       ;; Capacité à retenir l'eau [0..1]
  evaporation-multiplier     ;; Facteur d'évaporation selon sol

  ;; --- CULTURE ---
  crop-health                ;; Santé de la culture [0..100]
  crop-growth-stage          ;; Stade de croissance [0..100]

  ;; --- IRRIGATION ---
  is-irrigated               ;; booléen : reçoit de l'eau ce cycle
  water-received             ;; Quantité d'eau reçue ce cycle
]

;;==============================================================================
;; SECTION 4 : VARIABLES DES CAPTEURS IoT
;;==============================================================================

sensors-own [
  ;; --- IDENTITÉ ---
  sensor-id                  ;; Identifiant unique
  deployment-zone            ;; Zone géographique (1..4)

  ;; --- MESURES ---
  sensed-moisture            ;; Humidité mesurée (avec bruit)
  sensed-temperature         ;; Température mesurée
  raw-moisture               ;; Valeur réelle avant bruit (debug)

  ;; --- ÉNERGIE ---
  battery-level              ;; 0 à 100 (%)
  battery-consumption-rate   ;; Consommation par cycle

  ;; --- COMMUNICATION ---
  transmission-probability   ;; Probabilité de succès [0..1]

  ;; --- ÉTAT ---
  status                     ;; "active" | "low-battery" | "critical" | "dead"
  fault-type                 ;; "none" | "drift" | "stuck" | "noise"
  last-maintenance           ;; Jour de la dernière maintenance
]

;;==============================================================================
;; SECTION 5 : VARIABLES DES IRRIGATEURS
;;==============================================================================

irrigators-own [
  ;; --- IDENTITÉ ---
  irrigator-id               ;; Identifiant unique
  zone-id                    ;; Zone d'irrigation

  ;; --- ÉTAT ---
  is-active                  ;; booléen : en service
  is-on                      ;; booléen : arrose actuellement

  ;; --- CARACTÉRISTIQUES ---
  flow-rate                  ;; Débit (Litres/heure)
  coverage-radius            ;; Rayon d'arrosage en patches

  ;; --- COMPTABILITÉ ---
  water-dispensed            ;; Eau totale distribuée par cet irrigateur
  active-time                ;; Durée d'activation totale
]

;;==============================================================================
;; SECTION 6 : PROCÉDURES D'INITIALISATION
;;==============================================================================

;; -----------------------------------------------------------------------
;; to setup — Point d'entrée principal (bouton SETUP)
;; -----------------------------------------------------------------------
to setup
  clear-all
  reset-ticks

  ;; Initialiser les variables globales
  set sim-day     0
  set sim-hour    0
  set season      "spring"
  set global-irrigation-order false
  set total-water-consumed 0
  set total-crop-yield     0
  set total-evaporated     0
  set water-use-efficiency 0
  set avg-soil-moisture    50
  set stress-time          0
  ;; debug-mode est contrôlé par le widget SWITCH (pas besoin d'initialiser)

  ;; Construire le monde
  setup-environment
  setup-sensors
  setup-irrigators

  ;; Première mise à jour visuelle
  update-visualization

  output-print "=== SIMULATION INITIALISÉE ==="
  output-print (word "Terrain : " count patches " patches")
  output-print (word "Capteurs : " count sensors)
  output-print (word "Irrigateurs : " count irrigators)
end

;; -----------------------------------------------------------------------
;; to setup-environment — PHASE 1 : Création du terrain agricole
;; -----------------------------------------------------------------------
to setup-environment
  ask patches [
    ;; Attribution aléatoire du type de sol selon distribution réaliste
    ;; Argileux : 20% | Sableux : 40% | Limoneux : 40%
    let rand random 100
    ifelse rand < 20 [
      set soil-type "clay"
      set water-retention-rate   0.90   ;; Retient très bien l'eau
      set evaporation-multiplier 0.50   ;; Évapore lentement
    ] [
      ifelse rand < 60 [
        set soil-type "sandy"
        set water-retention-rate   0.30   ;; Retient peu l'eau
        set evaporation-multiplier 1.80   ;; Évapore rapidement
      ] [
        set soil-type "loam"
        set water-retention-rate   0.70   ;; Sol équilibré
        set evaporation-multiplier 1.00   ;; Évaporation normale
      ]
    ]

    ;; Humidité initiale homogène
    set soil-moisture     50
    set soil-temperature  20
    set crop-health       80
    set crop-growth-stage 10
    set is-irrigated      false
    set water-received    0
  ]
end

;; -----------------------------------------------------------------------
;; to setup-sensors — PHASE 2 : Déploiement des capteurs IoT
;; -----------------------------------------------------------------------
to setup-sensors
  let nb-sensors-to-create nb-capteurs   ;; Depuis le slider UI

  create-sensors nb-sensors-to-create [
    ;; Positionnement aléatoire sur le terrain
    setxy random-xcor random-ycor

    ;; Initialisation énergie et état
    set battery-level            100
    set battery-consumption-rate 0.1     ;; 0.1% par tick
    set status                   "active"
    set transmission-probability 0.95
    set fault-type               "none"
    set last-maintenance         0

    ;; Attribution d'un ID unique
    set sensor-id who

    ;; Zone géographique selon position
    set deployment-zone compute-zone pxcor pycor

    ;; Visualisation
    set shape "circle"
    set size  1.5
    set color green
  ]
end

;; -----------------------------------------------------------------------
;; to-report compute-zone — Calcule la zone géographique d'un capteur
;; -----------------------------------------------------------------------
to-report compute-zone [px py]
  ;; Divise le monde en 4 quadrants
  ifelse px >= 0 [
    ifelse py >= 0 [ report 1 ] [ report 4 ]
  ] [
    ifelse py >= 0 [ report 2 ] [ report 3 ]
  ]
end

;; -----------------------------------------------------------------------
;; to setup-irrigators — PHASE 4 : Déploiement des irrigateurs en grille 2×2
;; -----------------------------------------------------------------------
to setup-irrigators
  let positions (list
    (list (- (max-pxcor / 2)) (max-pycor / 2))    ;; Quadrant haut-gauche
    (list (max-pxcor / 2)     (max-pycor / 2))    ;; Quadrant haut-droit
    (list (- (max-pxcor / 2)) (- (max-pycor / 2)));; Quadrant bas-gauche
    (list (max-pxcor / 2)     (- (max-pycor / 2))));; Quadrant bas-droit

  let i 0
  create-irrigators 4 [
    let pos item i positions
    setxy (item 0 pos) (item 1 pos)
    set irrigator-id     i + 1
    set zone-id          i + 1
    set is-active        true
    set is-on            false
    set flow-rate        debit            ;; Depuis le slider UI
    set coverage-radius  25              ;; Rayon augmenté → ~77% couverture
    set water-dispensed  0
    set active-time      0

    ;; Visualisation
    set shape "triangle"
    set size  3
    set color cyan
    set i i + 1
  ]
end

;;==============================================================================
;; SECTION 7 : BOUCLE PRINCIPALE DE SIMULATION
;;==============================================================================

;; -----------------------------------------------------------------------
;; to go — Point d'entrée de la simulation (bouton GO, forever)
;; -----------------------------------------------------------------------
to go
  ;; Avancer le temps
  tick
  advance-time

  ;; Pipeline de simulation (séquence fixe à chaque cycle)
  update-weather         ;; 1. Météo
  apply-natural-effects  ;; 2. Évaporation + pluie
  sense-environment      ;; 3. Les capteurs lisent les données
  transmit-data          ;; 4. Transmission des mesures
  make-decision          ;; 5. Le moteur décide
  apply-irrigation       ;; 6. Les irrigateurs agissent
  grow-crops             ;; 7. Croissance des cultures
  update-battery         ;; 8. Consommation batterie
  update-metrics         ;; 9. Calcul des KPI
  update-visualization   ;; 10. Affichage
end

;; -----------------------------------------------------------------------
;; to advance-time — Avance l'horloge simulée
;; -----------------------------------------------------------------------
to advance-time
  set sim-hour sim-hour + 1
  if sim-hour >= 24 [
    set sim-hour 0
    set sim-day  sim-day + 1

    ;; Cycle annuel : réinitialiser après 365 jours
    if sim-day >= 365 [ set sim-day 0 ]

    ;; Changement de saison selon le jour de l'année
    let day-of-year sim-day mod 365
    ifelse day-of-year < 91 [
      set season "spring"
    ] [
      ifelse day-of-year < 182 [
        set season "summer"
      ] [
        ifelse day-of-year < 274 [
          set season "autumn"
        ] [
          set season "winter"
        ]
      ]
    ]
  ]
end

;;==============================================================================
;; SECTION 8 : MODULE ENVIRONNEMENT & MÉTÉO (Phase 1)
;;==============================================================================

;; -----------------------------------------------------------------------
;; to update-weather — Génère les conditions météorologiques du cycle
;; -----------------------------------------------------------------------
to update-weather
  ;; Température selon saison
  if season = "spring"  [ set current-temperature 15 + random-float 10 ]
  if season = "summer"  [ set current-temperature 28 + random-float 15 ]
  if season = "autumn"  [ set current-temperature 10 + random-float 10 ]
  if season = "winter"  [ set current-temperature  2 + random-float  8 ]

  ;; Ensoleillement selon l'heure du jour et la saison
  ifelse sim-hour >= 6 and sim-hour <= 20 [
    set current-sunlight 0.3 + random-float 0.7
    if season = "winter" [ set current-sunlight current-sunlight * 0.4 ]
  ] [
    set current-sunlight 0   ;; Nuit = pas de soleil
  ]

  ;; Précipitations (probabilité dépend de la saison)
  let rain-prob 0
  if season = "spring"  [ set rain-prob 25 ]  ;; 25% de chance de pluie
  if season = "summer"  [ set rain-prob  8 ]
  if season = "autumn"  [ set rain-prob 30 ]
  if season = "winter"  [ set rain-prob 20 ]

  ifelse random 100 < rain-prob [
    set current-rainfall random-float 10   ;; Pluie légère à modérée
  ] [
    set current-rainfall 0
  ]
end

;; -----------------------------------------------------------------------
;; to apply-natural-effects — Applique l'évaporation et la pluie sur les patches
;; -----------------------------------------------------------------------
to apply-natural-effects
  ask patches [
    ;; ÉVAPORATION : dépend du sol, de la température et de l'ensoleillement
    ;; Base plus élevée pour un bilan hydrique réaliste
    let evap-rate 0.25 * evaporation-multiplier * (0.2 + current-sunlight)
    if current-temperature > 30 [ set evap-rate evap-rate * 1.5 ]
    if current-temperature < 5  [ set evap-rate evap-rate * 0.5 ]

    ;; Appliquer l'évaporation
    set soil-moisture soil-moisture - evap-rate
    set total-evaporated total-evaporated + evap-rate

    ;; PRÉCIPITATIONS (coefficient réduit : 0.08 au lieu de 0.5)
    if current-rainfall > 0 [
      let rain-absorption water-retention-rate * current-rainfall * 0.08
      set soil-moisture soil-moisture + rain-absorption
    ]

    ;; Contrainte bornage [0, 100]
    if soil-moisture > 100 [ set soil-moisture 100 ]
    if soil-moisture < 0   [ set soil-moisture 0   ]

    ;; Réinitialisation indicateur d'irrigation pour ce cycle
    set is-irrigated  false
    set water-received 0
  ]
end

;;==============================================================================
;; SECTION 9 : MODULE CAPTEURS IoT (Phase 2)
;;==============================================================================

;; -----------------------------------------------------------------------
;; to sense-environment — Les capteurs lisent les données de leur patch
;; -----------------------------------------------------------------------
to sense-environment
  ask sensors [
    if status != "dead" [
      ;; Valeur réelle du patch sous le capteur
      set raw-moisture [soil-moisture] of patch-here
      set sensed-temperature [soil-temperature] of patch-here

      ;; Ajout du bruit de mesure gaussien (approximation par somme de uniformes)
      let noise (random-float 3) - 1.5   ;; ±1.5%
      set sensed-moisture raw-moisture + noise

      ;; Borner la mesure
      set sensed-moisture max (list 0 (min (list 100 sensed-moisture)))

      ;; Mode debug : affichage des données brutes
      if debug-mode [
        set label (word round sensed-moisture "%")
      ]
    ]
  ]
end

;; -----------------------------------------------------------------------
;; to transmit-data — Gestion de la transmission (probabiliste)
;; -----------------------------------------------------------------------
to transmit-data
  ;; La transmission échoue selon la probabilité propre à chaque capteur.
  ;; Dans notre architecture, l'Observer collecte uniquement les capteurs
  ;; dont la transmission est réussie ce tick.
  ;; La logique est intégrée dans make-decision.
end

;; -----------------------------------------------------------------------
;; to update-battery — Gestion de la batterie et des états des capteurs
;; -----------------------------------------------------------------------
to update-battery
  ask sensors [
    if status != "dead" [
      ;; Consommation d'énergie par cycle (0.003%/tick → ~2 ans sans recharge)
      set battery-level battery-level - 0.003

      ;; Recharge solaire pendant la journée (6h-20h)
      if sim-hour >= 6 and sim-hour <= 20 [
        let solar-charge 0.002
        if season = "summer" [ set solar-charge 0.003 ]
        if season = "winter" [ set solar-charge 0.001 ]
        set battery-level battery-level + solar-charge
      ]

      ;; Borner la batterie [0, 100]
      if battery-level > 100 [ set battery-level 100 ]
      if battery-level < 0   [ set battery-level 0   ]

      ;; Mise à jour du statut selon le niveau de batterie
      ifelse battery-level > 40 [
        set status "active"
        set transmission-probability 0.95
        set color green
      ] [
        ifelse battery-level > 20 [
          set status "low-battery"
          set transmission-probability 0.70
          set color orange
        ] [
          ifelse battery-level > 0 [
            set status "critical"
            set transmission-probability 0.40
            set color red
          ] [
            set status "dead"
            set transmission-probability 0.00
            set color gray
            if debug-mode [ set label "DEAD" ]
          ]
        ]
      ]
    ]
  ]
end

;;==============================================================================
;; SECTION 10 : MODULE DE DÉCISION (Phase 3)
;;==============================================================================

;; -----------------------------------------------------------------------
;; to make-decision — Moteur de décision avec hystérésis
;; -----------------------------------------------------------------------
to make-decision
  ;; Collecter uniquement les capteurs opérationnels ayant transmis
  let active-sensors sensors with [
    status != "dead" and
    (random-float 1) < transmission-probability
  ]

  if any? active-sensors [
    ;; Calcul de l'humidité moyenne à partir des capteurs valides
    set avg-soil-moisture mean [sensed-moisture] of active-sensors

    ;; Logique à seuils avec hystérésis
    ;; - Si humidité < seuil bas  → ON
    ;; - Si humidité > seuil haut → OFF
    ;; - Entre les deux           → maintenir l'état précédent (hystérésis)
    if avg-soil-moisture < moisture-threshold-low  [
      set global-irrigation-order true
    ]
    if avg-soil-moisture > moisture-threshold-high [
      set global-irrigation-order false
    ]
    ;; Entre les seuils : pas de changement d'état (anti-oscillation)
  ]

  ;; Incrémentation du temps de stress hydrique
  if avg-soil-moisture < moisture-threshold-low [
    set stress-time stress-time + 1
  ]
end

;;==============================================================================
;; SECTION 11 : MODULE D'IRRIGATION (Phase 4)
;;==============================================================================

;; -----------------------------------------------------------------------
;; to apply-irrigation — Les irrigateurs distribuent l'eau
;; -----------------------------------------------------------------------
to apply-irrigation
  ask irrigators [
    set is-on global-irrigation-order

    ifelse is-on [
      set active-time active-time + 1
      set color lime

      ;; COMPTABILITÉ EN LITRES RÉELS
      ;; Chaque irrigateur dépense 'flow-rate' L par tick actif
      set water-dispensed     water-dispensed + flow-rate
      set total-water-consumed total-water-consumed + flow-rate

      ;; DISTRIBUTION DE L'EAU aux patches secs dans le rayon
      ask patches in-radius coverage-radius [
        if soil-moisture < moisture-threshold-low [
          ;; Volume proportionnel au déficit, modéré par la rétention du sol
          let water-needed (moisture-threshold-low - soil-moisture) * 0.4
          let actual-water  water-needed * water-retention-rate

          set soil-moisture  soil-moisture + actual-water
          if soil-moisture > 100 [ set soil-moisture 100 ]
          set is-irrigated   true
          set water-received water-received + actual-water
        ]
      ]
    ] [
      set color cyan   ;; Cyan = en veille
    ]
  ]
end

;;==============================================================================
;; SECTION 12 : MODULE DE CROISSANCE DES CULTURES
;;==============================================================================

;; -----------------------------------------------------------------------
;; to grow-crops — Fait évoluer la santé et la croissance des cultures
;; -----------------------------------------------------------------------
to grow-crops
  ask patches [
    ;; La santé dépend de l'humidité du sol
    if soil-moisture < moisture-threshold-low [
      ;; Stress hydrique : la culture souffre
      set crop-health max (list 0 (crop-health - 0.5))
    ]
    if soil-moisture >= moisture-threshold-low and
       soil-moisture <= moisture-threshold-high [
      ;; Conditions optimales : croissance
      set crop-health min (list 100 (crop-health + 0.2))
      set crop-growth-stage min (list 100 (crop-growth-stage + 0.05))
    ]
    if soil-moisture > moisture-threshold-high [
      ;; Sur-irrigation : risque de noyade racinaire
      set crop-health max (list 0 (crop-health - 0.1))
    ]
  ]
end

;;==============================================================================
;; SECTION 13 : MÉTRIQUES ET VISUALISATION
;;==============================================================================

;; -----------------------------------------------------------------------
;; to update-metrics — Calcule les KPI de la simulation
;; -----------------------------------------------------------------------
to update-metrics
  ;; WUE = Rendement moyen / Eau consommée en kL
  ;; WUE > 1.5 = bon, WUE < 0.5 = mauvais
  set total-crop-yield mean [crop-growth-stage] of patches
  if total-water-consumed > 0 [
    ;; total-water-consumed en litres → diviser par 1000 pour kL
    ;; total-crop-yield en % (0–100) → multiplier par 10 pour normaliser
    set water-use-efficiency (total-crop-yield * 10) / (total-water-consumed / 1000)
  ]
end

;; -----------------------------------------------------------------------
;; to update-visualization — Rafraîchit l'affichage des patches
;; -----------------------------------------------------------------------
to update-visualization
  ask patches [
    ;; Couleur par bandes selon humidité (visible, sans scale-color)
    ;; Rouge = sec, Jaune = moyen, Vert = optimal, Bleu = saturé
    ifelse soil-moisture < 20 [
      set pcolor 13                ;; Rouge vif = très sec
    ] [
      ifelse soil-moisture < 35 [
        set pcolor 25              ;; Orange = sec
      ] [
        ifelse soil-moisture < 55 [
          set pcolor 44            ;; Jaune = modéré
        ] [
          ifelse soil-moisture < 75 [
            ;; Nuancer le vert selon le type de sol
            ifelse soil-type = "clay"  [ set pcolor 63 ]
            [ ifelse soil-type = "sandy" [ set pcolor 57 ]
              [ set pcolor 56 ] ]       ;; Vert = optimal
          ] [
            set pcolor 96          ;; Bleu ciel = sol saturé
          ]
        ]
      ]
    ]

    ;; Surimpression bleue si irrigation active ce tick
    if is-irrigated [ set pcolor 105 ]
  ]

  ;; Mettre à jour la taille des capteurs selon leur état
  ask sensors [
    ifelse status = "dead" [
      set size 0.6
      set color gray
    ] [
      set size 1.5
    ]
  ]
end

;;==============================================================================
;; SECTION 14 : BOUTON RESET
;;==============================================================================

;; -----------------------------------------------------------------------
;; to reset — Remet à zéro uniquement les KPI (sans relancer le setup)
;; -----------------------------------------------------------------------
to reset
  set total-water-consumed 0
  set total-crop-yield     0
  set total-evaporated     0
  set water-use-efficiency 0
  set stress-time          0
  set sim-day              0
  set sim-hour             0
  output-print "=== KPI RÉINITIALISÉS ==="
end

;;==============================================================================
;; SECTION 15 : PROCÉDURES UTILITAIRES
;;==============================================================================

;; -----------------------------------------------------------------------
;; to-report count-sensors-by-status — Compte les capteurs par état
;; -----------------------------------------------------------------------
to-report count-sensors-by-status [s]
  report count sensors with [status = s]
end

;; -----------------------------------------------------------------------
;; to-report sensors-alive — Nombre de capteurs encore opérationnels
;; -----------------------------------------------------------------------
to-report sensors-alive
  report count sensors with [status != "dead"]
end

;; -----------------------------------------------------------------------
;; to-report water-economy-pct — Économie d'eau vs arrosage continu
;; Arrosage continu = flow-rate × coverage-radius² × π × ticks
;; -----------------------------------------------------------------------
to-report water-economy-pct
  ;; Référence : 4 irrigateurs ON en permanence au débit maximal
  let reference-water 4 * debit * ticks   ;; L si on n'avait JAMAIS arrêté
  if reference-water = 0 [ report 0 ]
  ;; Positif = économie, Négatif = surconsoommation (impossible avec cette référence)
  report ((reference-water - total-water-consumed) / reference-water) * 100
end

;;==============================================================================
;; FIN DU FICHIER
;;==============================================================================
@#$#@#$#@
GRAPHICS-WINDOW
210
10
748
549
-1
-1
5.28
1
10
1
1
1
0
0
0
1
-50
50
-50
50
1
1
1
ticks
30.0

BUTTON
14
10
78
43
setup
setup
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
84
10
147
43
go
go
T
1
T
OBSERVER
NIL
NIL
NIL
NIL
0

BUTTON
153
10
216
43
reset
reset
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

SLIDER
14
55
216
88
moisture-threshold-low
moisture-threshold-low
10.0
50.0
30.0
1.0
1
%
HORIZONTAL

SLIDER
14
95
216
128
moisture-threshold-high
moisture-threshold-high
50.0
90.0
70.0
1.0
1
%
HORIZONTAL

SLIDER
14
135
216
168
debit
debit
1.0
10.0
5.0
1.0
1
L/h
HORIZONTAL

SLIDER
14
175
216
208
nb-capteurs
nb-capteurs
10.0
100.0
30.0
5.0
1
NIL
HORIZONTAL

SWITCH
14
215
216
248
debug-mode
debug-mode
1
1
-1000

OUTPUT
14
260
216
410
10

TEXTBOX
14
415
216
575
LEGENDE:\n* Vert = Capteur actif\n* Orange = Batt. faible\n* Rouge = Batt. critique\n* Gris = Capteur mort\n> Cyan = Irrigateur veille\n> Vert = Irrigateur actif
10
0.0
1

MONITOR
760
10
905
55
Jour Simule
sim-day
0
1
11

MONITOR
760
60
905
105
Eau Totale (L)
round total-water-consumed
0
1
11

MONITOR
760
110
905
155
WUE
precision water-use-efficiency 2
2
1
11

MONITOR
760
160
905
205
Humidite Moy. (%)
precision avg-soil-moisture 1
1
1
11

MONITOR
760
210
905
255
Capteurs Actifs
sensors-alive
0
1
11

MONITOR
760
260
905
305
Saison
season
0
1
11

MONITOR
760
310
905
355
Economie eau (%)
precision water-economy-pct 1
1
1
11

MONITOR
760
360
905
405
Stress hydrique (h)
stress-time
0
1
11

PLOT
915
10
1185
180
Humidite Moyenne du Sol
Temps (ticks)
Humidite (%)
0.0
100.0
0.0
100.0
true
true
"" ""
PENS
"Humidite" 1.0 0 -13345367 true "" "plot avg-soil-moisture"
"Seuil bas" 1.0 0 -2674135 true "" "plot moisture-threshold-low"
"Seuil haut" 1.0 0 -10899396 true "" "plot moisture-threshold-high"

PLOT
915
185
1185
355
Consommation Eau
Temps (ticks)
Eau (L)
0.0
100.0
0.0
100.0
true
false
"" ""
PENS
"Eau" 1.0 0 -13345367 true "" "plot total-water-consumed"

PLOT
915
360
1185
530
Etat des Capteurs
Temps (ticks)
Nombre
0.0
100.0
0.0
30.0
true
true
"" ""
PENS
"Actifs" 1.0 0 -10899396 true "" "plot count-sensors-by-status \"active\""
"Low-Bat" 1.0 0 -955883 true "" "plot count-sensors-by-status \"low-battery\""
"Critical" 1.0 0 -2674135 true "" "plot count-sensors-by-status \"critical\""
"Morts" 1.0 0 -7500403 true "" "plot count-sensors-by-status \"dead\""

@#$#@#$#@
## Simulation SMA -- Irrigation Intelligente

Systeme Multi-Agents simulant un reseau de capteurs IoT et un moteur de decision pour l'irrigation agricole de precision.

### Utilisation
1. Cliquer setup pour initialiser le monde
2. Ajuster les sliders (seuil-bas, seuil-haut, debit, nb-capteurs)
3. Cliquer go pour lancer la simulation

### KPI
- WUE > 1.5 : bon rendement hydrique
- Economie eau > 30% : objectif principal
- Stress hydrique < 10% du temps : cultures saines
@#$#@#$#@
default
true
0
Polygon -7500403 true true 150 5 40 250 150 205 260 250

circle
false
0
Circle -7500403 true true 0 0 300

triangle
false
0
Polygon -7500403 true true 150 30 15 255 285 255

@#$#@#$#@
NetLogo 6.4.0
@#$#@#$#@

@#$#@#$#@

@#$#@#$#@

@#$#@#$#@

@#$#@#$#@
default
0.0
-0.2 0 0.0 1.0
0.0 1 1.0 0.0
0.2 0 0.0 1.0
link direction
true
0
Line -7500403 true 150 150 90 180
Line -7500403 true 150 150 210 180

@#$#@#$#@
0
@#$#@#$#@
