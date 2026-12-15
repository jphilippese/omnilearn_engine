# Design System OmniLearn (Sprint 7)

Source unique : `lib/core/theme/`. Les écrans lisent les jetons via
`Theme.of(context)`, `context.omni` et `context.palette` ; aucune couleur,
taille de police ni durée n'est codée en dur ailleurs.

## Ambiances (`AgeStyle`)

| Ambiance | Tranches | Rayon carte | Élévation | Cible min. | Corps / titre / grand titre (sp) |
|---|---|---|---|---|---|
| `eveil` | 3–5 | 28 | ombre douce (2) | 64 dp | 20 / 26 / 32 |
| `primary` | 6–10 | 16 | 1 | 48 dp | 17 / 22 / 28 |
| `middle` | 11–14 | 10 | 0 + contour | 48 dp | 17 / 22 / 28 |
| `mature` | 15–18, Adulte | 10 | 0 + contour | 48 dp | 16 / 20 / 24 |

- Le profil actif fixe l'ambiance (`activeAgeStyleProvider`). Sans profil
  (Réglages, espace parent, choix du mode, sélection) : `mature`.
- Un profil `TUTOR` reste en `mature` ; « Guider » et la séance accompagnée
  passent dans l'ambiance de l'élève (`AgeThemeScope`).
- Clair ou sombre : réglage du système.
- Police : Atkinson Hyperlegible (Regular, Bold ; SIL OFL 1.1), embarquée.
- Polices de secours (TP.7), embarquées : Noto Sans (Regular, Bold ; SIL OFL 1.1) pour ρ, les indices ₁₂₃₆ et les exposants ⁶ ⁻, puis KaTeX_Main de `flutter_math_fork` pour →. Aucune police système n'est nécessaire : `test/core/theme/font_coverage_test.dart` échoue si un texte du seed ou des `app_*.arb` contient un caractère absent de ces polices.
- Formules : taille du style reçu (≥ 18 sp), graisse normale, défilement
  horizontal plutôt que réduction (`fittedMath`).
- Espacements : 4, 8, 12, 16, 24, 32, 48 (× 1,25 en Éveil).
- Animations (`OmniMotion`) : 150 / 250 / 400 ms, `easeOutCubic`, durée
  nulle si `MediaQuery.disableAnimations`.
- Série : symbole 🌱, jamais de compte à rebours ni de perte affichée.

## Composants (T7.2)

- `MasteryRing` : arc primaire, puis succès dès 80 % (coche) ; pourcentage
  écrit au centre, libellé lu par le lecteur d'écran.
- `OmniBadge` : icône + texte (« Tu en es ici », « Devoir », « Maîtrisé »),
  4 tons AA — jamais la couleur seule.
- `ProgressBanner` : Défi de la semaine / Objectif de classe ; barre qui ne
  fait que progresser, aucune échéance ni perte affichée.
- Texte agrandi (> ×1,3) : l'anneau passe au-dessus du nom des concepts,
  « Espace parent » devient une icône avec infobulle, les tuiles de profils
  grandissent au lieu de réduire le texte.

## Animations et retours haptiques (T7.3)

| Moment | Animation | Haptique |
|---|---|---|
| Étape juste (`STEP_SOLVER`) | ligne qui glisse en place, 250 ms | `lightImpact` |
| Étape fausse | aucune (message seulement) | aucun |
| Balance (`DYNAMIC_BALANCER`) | fléau vers la nouvelle inclinaison, 400 ms | `lightImpact` à l'équilibre |
| Palier de série franchi | « pop » de la pastille 🌱, 400 ms, une fois | `lightImpact` |
| Kudos envoyé | cœur qui apparaît dans la confirmation, 400 ms | `lightImpact` |

Aucune animation en boucle (WCAG 2.2.2). `PopIn`, `OnceCelebration` et les
transitions de la balance lisent `OmniMotion.of(context, …)` : durée nulle
si l'utilisateur a demandé la réduction des animations.

## Couleurs et contrastes (WCAG 2.2 AA)

Neutres communs (clair / sombre) : fond `#FFFBF5` / `#15120F`, carte
`#FFFFFF` / `#221E1A`, texte `#1F1B16` / `#F4EEE6`, texte secondaire
`#51463B` / `#D2C6B8`, contour `#8A7B6E` / `#9C8F82`.

| Couple | Clair | Sombre |
|---|---|---|
| texte / fond · carte | 16,61 · 17,12 | 16,19 · 14,36 |
| texte secondaire / fond · carte | 8,90 · 9,17 | 11,12 · 9,86 |
| succès · erreur · avertissement / carte | 5,38 · 6,57 · 6,79 | 9,11 · 8,20 · 10,10 |
| texte / fond succès · erreur | 13,27 · 11,28 | 9,85 · 10,07 |
| contour / carte · fond | 4,09 · 3,96 | 5,25 · 5,92 |
| Éveil `#C2410C` / `#FDBA74` : sur primaire · conteneur · primaire/carte | 5,18 · 10,55 · 5,18 | 9,62 · 8,78 · 9,82 |
| Junior `#4F46E5` / `#AAB2FF` : idem | 6,29 · 10,85 · 6,29 | 7,86 · 8,89 · 8,29 |
| Mature `#24548F` / `#A7C5EC` : idem | 7,66 · 11,85 · 7,66 | 8,99 · 9,47 · 9,33 |
| accent / carte (Éveil · Junior · Mature) | 5,36 · 5,47 · 7,01 | 9,51 · 11,19 · 9,15 |
| badge / texte du badge | 10,26 | 6,09 |

La piste des anneaux et barres (`ringTrack`) est décorative : la valeur est
toujours écrite et l'arc (couleur primaire) atteint ≥ 3:1 sur elle.
`test/core/theme/omni_theme_test.dart` recalcule tous ces couples à chaque
`flutter test`.

## Goldens

`test/goldens/` : spécimen par ambiance × clair/sombre × texte ×1/×2 à
360 dp ; sélection des profils, accueil et leçon par ambiance × clair/sombre
à texte ×2 (`redesign_golden_test.dart`, qui vérifie aussi l'absence de
débordement à ×1/×2 et l'audit d'accessibilité à ×1). Générés sur macOS (`flutter test test/goldens --update-goldens`) ;
le rendu peut différer sur une autre plateforme.
