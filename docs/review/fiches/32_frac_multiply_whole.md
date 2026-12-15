# Fiche de relecture — 32 · `frac_multiply_whole` — Multiplier une fraction par un entier

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche PRIMARY_6_10
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_multiply_whole
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_multiply_whole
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_multiply_whole --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_multiply_whole --consent
```

## Contenu à relire

### 32 · `frac_multiply_whole` — Multiplier une fraction par un entier

- EN : Multiplying a fraction by a whole number · ES : Multiplicar una fracción por un número entero
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : Multiplying a fraction by a whole number means adding it several times: multiply the top, keep the bottom.
  - FR : Multiplier une fraction par un nombre entier, c'est l'additionner plusieurs fois : on multiplie le haut et on garde le bas.
  - ES : Multiplicar una fracción por un número entero es sumarla varias veces: se multiplica el de arriba y se conserva el de abajo.
- Analogie
  - EN : 3 friends each eat 2/10 of a cake: together they eat 6/10 of the cake.
  - FR : 3 amis mangent chacun 2/10 d'un gâteau : ensemble, ils en mangent les 6/10.
  - ES : 3 amigos se comen cada uno 2/10 de un pastel: juntos se comen 6/10 del pastel.
- Exemple
  - EN : Calculate 4 × 2/9.
  - FR : Calcule 4 × 2/9.
  - ES : Calcula 4 × 2/9.
- Étape 1 : `4 \times \frac{2}{9} = \frac{2}{9} + \frac{2}{9} + \frac{2}{9} + \frac{2}{9}`
  - EN : 4 × 2/9 means 2/9 + 2/9 + 2/9 + 2/9.
  - FR : 4 × 2/9, c'est 2/9 + 2/9 + 2/9 + 2/9.
  - ES : 4 × 2/9 es 2/9 + 2/9 + 2/9 + 2/9.
- Étape 2 : `4 \times 2 = 8`
  - EN : Multiply the top: 4 × 2 = 8.
  - FR : Multiplie le haut : 4 × 2 = 8.
  - ES : Multiplica el de arriba: 4 × 2 = 8.
- Étape 3 : `4 \times \frac{2}{9} = \frac{8}{9}`
  - EN : Keep the bottom: 4 × 2/9 = 8/9.
  - FR : Garde le bas : 4 × 2/9 = 8/9.
  - ES : Conserva el de abajo: 4 × 2/9 = 8/9.
- Piège : ~~`4 \times \frac{2}{9} = \frac{8}{36}`~~
  - EN : Multiplying the bottom as well.
  - FR : Multiplier aussi le nombre du bas.
  - ES : Multiplicar también el de abajo.
- Correction : `4 \times \frac{2}{9} = \frac{8}{9}`
  - EN : Only the number of parts grows; the parts are still ninths.
  - FR : Seul le nombre de parts augmente ; les parts restent des neuvièmes.
  - ES : Solo aumenta el número de partes; las partes siguen siendo novenos.
- [ ] Leçon approuvée

#### `frac_multiply_whole_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : 2 × 1/4 means 1/4 + 1/4. Build it on the model.
- FR : 2 × 1/4, c'est 1/4 + 1/4. Construis-le sur le modèle.
- ES : 2 × 1/4 es 1/4 + 1/4. Constrúyelo en el modelo.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_multiply_whole_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 2 × 3/8 means 3/8 + 3/8. Build it on the model.
- FR : 2 × 3/8, c'est 3/8 + 3/8. Construis-le sur le modèle.
- ES : 2 × 3/8 es 3/8 + 3/8. Constrúyelo en el modelo.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_multiply_whole_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 2 × 2/6 means 2/6 + 2/6. Build it on the model.
- FR : 2 × 2/6, c'est 2/6 + 2/6. Construis-le sur le modèle.
- ES : 2 × 2/6 es 2/6 + 2/6. Constrúyelo en el modelo.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_multiply_whole_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : 2 × 2/5 means 2/5 + 2/5. Build it on the model.
- FR : 2 × 2/5, c'est 2/5 + 2/5. Construis-le sur le modèle.
- ES : 2 × 2/5 es 2/5 + 2/5. Constrúyelo en el modelo.
- Réponse attendue : **4/5**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_multiply_whole_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : 2 × 1/6 means 1/6 + 1/6. Build it on the model.
- FR : 2 × 1/6, c'est 1/6 + 1/6. Construis-le sur le modèle.
- ES : 2 × 1/6 es 1/6 + 1/6. Constrúyelo en el modelo.
- Réponse attendue : **1/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_b_ar_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A 45-gallon tank is 2/3 full. How many gallons are in it?
- FR : Une cuve de 45 gallons est remplie aux 2/3. Combien de gallons contient-elle ?
- ES : — (repli anglais)
- Réponse attendue : **30**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

