# Fiche de relecture — 66 · `slope_proportional` — Proportionnalité et pente (y = kx)

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche MIDDLE_11_14
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept slope_proportional
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept slope_proportional
```

## Étape 2 — Relecture par un enseignant (`expert_reviewed`)

- Nom : ____________ · Matière : ____________
- [ ] Accepte que son nom apparaisse comme relecteur (obligatoire : `--consent`)
- [ ] Contenu exact et conforme au programme
- [ ] Vocabulaire et notations d'usage en classe
- [ ] Erreurs types réalistes
- Remarques : 
- Date : ____________

Puis, par Philippe uniquement, avec l'accord écrit de l'enseignant :

```sh
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept slope_proportional --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept slope_proportional --consent
```

## Contenu à relire

### 66 · `slope_proportional` — Proportionnalité et pente (y = kx)

- EN : Proportional relationships and slope (y = kx) · ES : Proporcionalidad y pendiente (y = kx)
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : In a proportional situation, y = kx: the slope k is the amount of y for 1 unit of x, so k = y ÷ x.
  - FR : Dans une situation de proportionnalité, y = kx : la pente k est la quantité de y pour 1 unité de x, donc k = y ÷ x.
  - ES : En una situación proporcional, y = kx: la pendiente k es la cantidad de y por cada unidad de x, así que k = y ÷ x.
- Analogie
  - EN : Fuel: if 1 litre costs k euros, x litres cost k times x.
  - FR : Le carburant : si 1 litre coûte k euros, x litres coûtent k fois x.
  - ES : El combustible: si 1 litro cuesta k euros, x litros cuestan k por x.
- Exemple
  - EN : A candle burns 15 mm in 5 minutes (y = kx). Find k.
  - FR : Une bougie brûle de 15 mm en 5 minutes (y = kx). Trouve k.
  - ES : Una vela se consume 15 mm en 5 minutos (y = kx). Halla k.
- Étape 1 : `5k = 15`
  - EN : Replace x by 5 and y by 15.
  - FR : Remplace x par 5 et y par 15.
  - ES : Sustituye x por 5 e y por 15.
- Étape 2 : `k = \frac{15}{5} = 3`
  - EN : Divide both sides by 5.
  - FR : Divise les deux membres par 5.
  - ES : Divide los dos miembros entre 5.
- Étape 3 : `y = 3x`
  - EN : k = 3 mm per minute, so y = 3x.
  - FR : k = 3 mm par minute, donc y = 3x.
  - ES : k = 3 mm por minuto, así que y = 3x.
- Piège : ~~`k = \frac{5}{15}`~~
  - EN : Computing x ÷ y instead of y ÷ x.
  - FR : Calculer x ÷ y au lieu de y ÷ x.
  - ES : Calcular x ÷ y en lugar de y ÷ x.
- Correction : `k = \frac{15}{5} = 3`
  - EN : The slope is 'y per x': y on top, x underneath.
  - FR : La pente, c'est « y par x » : y en haut, x en bas.
  - ES : La pendiente es «y por cada x»: y arriba, x abajo.
- [ ] Leçon approuvée

#### `slope_proportional_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A tap fills 18 L in 6 min (y = kx). Find k in L per minute. Solve 6k = 18.
- FR : Un robinet remplit 18 L en 6 min (y = kx). Trouve k en L par minute. Résous 6k = 18.
- ES : Un grifo llena 18 L en 6 min (y = kx). Halla k en L por minuto. Resuelve 6k = 18.
- Réponse attendue : **k = 3**
  - Étape s1 : ÷ 6 → 3
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `slope_proportional_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A spring stretches 12 cm under 4 kg (y = kx). Find the slope k. Solve 4k = 12.
- FR : Un ressort s'allonge de 12 cm sous 4 kg (y = kx). Trouve la pente k. Résous 4k = 12.
- ES : Un muelle se estira 12 cm con 4 kg (y = kx). Halla la pendiente k. Resuelve 4k = 12.
- Réponse attendue : **k = 3**
  - Étape s1 : ÷ 4 → 3
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `slope_proportional_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A line y = kx passes through (5, 8). Find k. Solve 5k = 8.
- FR : Une droite y = kx passe par (5 ; 8). Trouve k. Résous 5k = 8.
- ES : Una recta y = kx pasa por (5, 8). Halla k. Resuelve 5k = 8.
- Réponse attendue : **k = 1.6**
  - Étape s1 : ÷ 5 → 1.6
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `slope_proportional_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : y = kx and y = 10 when x = 2.5. Find k. Solve 2.5k = 10.
- FR : y = kx et y = 10 quand x = 2,5. Trouve k. Résous 2,5k = 10.
- ES : y = kx e y = 10 cuando x = 2,5. Halla k. Resuelve 2,5k = 10.
- Réponse attendue : **k = 4**
  - Étape s1 : ÷ 2.5 → 4
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `slope_proportional_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A line y = kx passes through (8, 6). Find k as a fraction. Solve 8k = 6.
- FR : Une droite y = kx passe par (8 ; 6). Trouve k sous forme de fraction. Résous 8k = 6.
- ES : Una recta y = kx pasa por (8, 6). Halla k como fracción. Resuelve 8k = 6.
- Réponse attendue : **k = 3/4**
  - Étape s1 : ÷ 8 → 3/4
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

