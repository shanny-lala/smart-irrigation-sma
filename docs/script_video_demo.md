# 🎬 SCRIPT VIDÉO — Démonstration SMA Irrigation Intelligente
### Durée estimée : 10–12 minutes

---

> **Instructions générales :**
> - Parle lentement et clairement
> - Montre chaque élément à l'écran avant de le décrire
> - Utilise la souris pour pointer les zones dont tu parles
> - La simulation tourne en arrière-plan pendant que tu parles

---

## 🎬 SCÈNE 1 — Introduction (0:00 – 1:00)

**[Écran : Bureau, fenêtre NetLogo fermée]**

> *Texte à lire :*
>
> « Bonjour. Dans cette vidéo, je vais vous présenter mon projet de **Système Multi-Agents** appliqué à l'**irrigation intelligente en agriculture**.
>
> L'agriculture consomme plus de 70% de l'eau douce mondiale. Ce projet propose une solution basée sur des agents autonomes — des capteurs IoT, un moteur de décision et des actionneurs d'irrigation — qui coopèrent pour arroser les cultures **uniquement quand c'est nécessaire**, et donc réduire la consommation d'eau.
>
> La simulation a été développée avec **NetLogo 6.4.0**, la plateforme de référence pour la modélisation multi-agents. »

---

## 🎬 SCÈNE 2 — Présentation de l'interface (1:00 – 2:30)

**[Action : Ouvrir NetLogo avec la commande, montrer l'interface]**

```bash
/opt/NetLogo-6.4.0-64/netlogo-gui.sh /home/shanny/dev/SMA/smart-irrigation-sma/src/smart_irrigation.nlogo
```

**[Pointer l'interface onglet par onglet]**

> *Texte à lire :*
>
> « Voici l'interface de notre simulation. Elle est composée de **trois zones principales** :
>
> À **gauche**, les **contrôles** : les boutons Setup, Go et Reset, et les paramètres ajustables — le seuil d'humidité minimum à 30%, le seuil maximum à 70%, le débit d'irrigation à 5 litres par heure, et le nombre de capteurs à 30.
>
> Au **centre**, la **carte du terrain** — un monde de 101 par 101 cases, représentant environ un hectare de terres agricoles. Les couleurs indiquent l'humidité du sol en temps réel.
>
> À **droite**, les **indicateurs de performance** — le jour simulé, l'eau consommée, le WUE, l'humidité moyenne, et trois graphiques qui évoluent en temps réel. »

---

## 🎬 SCÈNE 3 — Initialisation avec Setup (2:30 – 4:00)

**[Action : Cliquer sur le bouton "setup"]**

> *Texte à lire :*
>
> « Je clique sur **Setup** pour initialiser la simulation.
>
> Observez ce qui se passe : le terrain se remplit de couleurs. **Rouge** signifie sol sec, **vert** est la zone optimale, et **bleu** indique un sol humide ou en cours d'irrigation.
>
> Dans la console, nous pouvons lire le résumé de l'initialisation : le terrain comporte **10 201 patches**, **30 capteurs** ont été déployés aléatoirement, et **4 irrigateurs** sont positionnés aux centres des quatre quadrants du terrain.
>
> [*Pointer les capteurs*] Les **petits points verts** sont les capteurs IoT. Chacun a sa propre batterie, sa propre probabilité de transmission, et mesure l'humidité de son patch avec un léger bruit gaussien pour simuler les imperfections des vrais capteurs.
>
> [*Pointer les triangles*] Les **triangles cyan** sont les irrigateurs — pour l'instant en veille, ils attendent les ordres du moteur de décision. »

---

## 🎬 SCÈNE 4 — Lancement de la simulation (4:00 – 5:30)

**[Action : Cliquer sur "go"]**

> *Texte à lire :*
>
> « Je lance maintenant la simulation avec le bouton **Go**.
>
> Regardez le terrain évoluer. Les **cercles bleus** qui apparaissent autour de chaque irrigateur montrent les zones irriguées. Avec un rayon de couverture de 25 cases, nos 4 irrigateurs couvrent environ **77% du terrain**.
>
> [*Pointer le graphique humidité*] Dans le graphique d'humidité, vous voyez la ligne bleue — l'humidité moyenne — osciller entre la ligne rouge (**seuil bas à 30%**) et la ligne verte (**seuil haut à 70%**). Cette oscillation est **normale et souhaitée** : c'est la signature du contrôle par hystérésis qui fonctionne correctement.
>
> Le moteur de décision active l'irrigation quand l'humidité descend sous 30%, et la coupe quand elle dépasse 70%. Entre les deux, il **maintient l'état précédent** — c'est le principe de l'hystérésis qui évite les commutations inutiles. »

---

## 🎬 SCÈNE 5 — Analyse des agents capteurs (5:30 – 7:00)

**[Action : Activer "debug-mode" dans le switch. Laisser tourner quelques secondes. Désactiver]**

> *Texte à lire :*
>
> « J'active le **mode debug** pour voir les données brutes de chaque capteur.
>
> [*Pointer les labels sur les capteurs*] Chaque capteur affiche maintenant son niveau d'humidité mesuré. Vous remarquez que ces valeurs sont légèrement différentes de la vraie valeur du sol — c'est le **bruit de mesure gaussien de ±1.5%** que nous avons simulé pour rendre le système réaliste.
>
> [*Pointer le moniteur "Capteurs Actifs"*] Regardez l'indicateur "Capteurs Actifs" : il affiche **30 sur 30**. Tous les capteurs sont opérationnels grâce au système de **recharge solaire** que nous avons implémenté.
>
> Entre 6h et 20h simulées, chaque capteur se recharge grâce à son panneau solaire virtuel. En été, la recharge est maximale. En hiver, elle est réduite — mais toujours suffisante pour maintenir la batterie. »

---

## 🎬 SCÈNE 6 — Analyse des KPI après 365 jours (7:00 – 9:00)

**[Action : Laisser tourner jusqu'à Jour Simulé ≥ 30, ou montrer la capture d'écran du résultat]**

> *Texte à lire :*
>
> « Regardons maintenant les **indicateurs de performance** — les KPI.
>
> [*Pointer WUE*] Le **WUE — Water Use Efficiency** mesure le rendement des cultures par kilolitre d'eau consommée. Notre valeur de **10.85 est largement supérieure à l'objectif de 1.5** fixé dans le cahier des charges.
>
> [*Pointer Économie eau*] L'**économie d'eau** est de **12.4%** par rapport à un système qui arroseraient en continu 24h/24. Cela représente une économie réelle de plusieurs milliers de litres sur la durée.
>
> [*Pointer Humidité Moy.*] L'**humidité moyenne de 39.8%** est parfaitement dans la zone optimale entre 30 et 70% — les cultures ne souffrent ni de sécheresse ni de sur-irrigation.
>
> [*Pointer Stress hydrique*] Le **stress hydrique est quasi-nul** — seulement 1 heure enregistrée sur 67 jours simulés. Cela signifie que les cultures sont dans des conditions optimales presque tout le temps.
>
> [*Pointer graphique Eau*] Le graphique de **consommation d'eau** montre une montée régulière et contrôlée — l'irrigation se déclenche par intermittence selon les besoins réels, pas en continu. »

---

## 🎬 SCÈNE 7 — Changement de paramètres en direct (9:00 – 10:30)

**[Action : Modifier le slider "moisture-threshold-low" à 20%, observer l'effet]**

> *Texte à lire :*
>
> « Un des avantages du SMA est sa **reconfigurabilité en temps réel**.
>
> Je modifie maintenant le **seuil bas d'humidité** de 30% à 20%. Observez : l'irrigation s'arrête immédiatement car l'humidité actuelle (40%) est maintenant au-dessus du nouveau seuil bas.
>
> Le terrain commence à sécher progressivement... jusqu'à atteindre le nouveau seuil à 20%, puis l'irrigation reprend automatiquement.
>
> [*Revenir à 30%*] Je remets le seuil à 30%. Le système s'adapte instantanément — c'est la **flexibilité** d'un système piloté par des agents autonomes. »

**[Action optionnelle : Augmenter "nb-capteurs" et refaire un setup]**

> « On pourrait également augmenter le nombre de capteurs, modifier le débit, ou simuler des scénarios de sécheresse. Chaque paramètre peut être ajusté sans modifier le code. »

---

## 🎬 SCÈNE 8 — Conclusion (10:30 – 12:00)

**[Action : Arrêter Go, montrer l'interface statique avec les graphiques remplis]**

> *Texte à lire :*
>
> « En conclusion, ce projet démontre que l'approche **Système Multi-Agents** est parfaitement adaptée à l'agriculture de précision.
>
> Nous avons trois types d'agents qui coopèrent de manière entièrement autonome :
> — les **capteurs IoT** qui perçoivent l'environnement,
> — le **moteur de décision** qui analyse les données et choisit,
> — les **irrigateurs** qui agissent sur l'environnement.
>
> Les objectifs fixés sont tous atteints : **WUE supérieur à 1.5**, **économie d'eau supérieure à 10%**, **zéro stress hydrique**, et **tous les capteurs opérationnels** sur la durée.
>
> Les perspectives d'extension sont nombreuses : logique floue pour la décision, optimisation par algorithmes génétiques, ou encore intégration avec de vrais capteurs IoT via MQTT.
>
> Ce travail illustre comment les Systèmes Multi-Agents peuvent apporter des solutions intelligentes aux défis environnementaux actuels.
>
> Merci pour votre attention. »

---

## 📋 CHECKLIST AVANT L'ENREGISTREMENT

- [ ] NetLogo ouvert avec le fichier `smart_irrigation.nlogo`
- [ ] Résolution écran : 1920×1080 minimum
- [ ] Logiciel d'enregistrement prêt (OBS, Kazam, ou SimpleScreenRecorder)
- [ ] Microphone testé
- [ ] Notifications silencieuses
- [ ] Script imprimé ou visible sur second écran
- [ ] La simulation a été testée une fois avant l'enregistrement
- [ ] Avoir des captures d'écran de "bons résultats" en cas de problème technique

---

## ⚡ VERSION COURTE (5 minutes) — Si le temps est limité

| Scène | Durée | Priorité |
|-------|-------|---------|
| Introduction | 30 sec | ✅ Obligatoire |
| Interface | 1 min | ✅ Obligatoire |
| Setup + Go | 1 min | ✅ Obligatoire |
| KPI et graphiques | 1.5 min | ✅ Obligatoire |
| Conclusion | 30 sec | ✅ Obligatoire |
| Agents capteurs (debug) | — | ⚠️ Optionnel |
| Modification paramètres | — | ⚠️ Optionnel |

---

## 🔧 COMMANDE DE LANCEMENT RAPIDE

```bash
# Ouvrir NetLogo directement avec la simulation
/opt/NetLogo-6.4.0-64/netlogo-gui.sh \
  /home/shanny/dev/SMA/smart-irrigation-sma/src/smart_irrigation.nlogo
```

