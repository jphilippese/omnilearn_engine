# Fiche de relecture — 110 · `customary_units` — Unités de mesure américaines

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 7 (brouillons : 7, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche HIGH_15_18
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept customary_units
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept customary_units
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept customary_units --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept customary_units --consent
```

## Contenu à relire

### 110 · `customary_units` — Unités de mesure américaines

- EN : US customary units · ES : Unidades de medida estadounidenses
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Customary units are not base 10: 12 inches = 1 foot, 3 feet = 1 yard, 16 ounces = 1 pound, 4 quarts = 1 gallon, 60 minutes = 1 hour. Multiply to go to a smaller unit, divide to go to a bigger one.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Like making change: one foot is a "coin" worth 12 inches.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : How many inches are in 5 ft 7 in?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `5 \times 12 = 60`
  - EN : 5 feet is 5 groups of 12 inches.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `60 + 7 = 67`
  - EN : Add the 7 extra inches.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `67 \text{ in}`
  - EN : 5 ft 7 in = 67 in.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`5\text{ ft } 7\text{ in} = 5.7\text{ ft}`~~
  - EN : Treating 5 ft 7 in as 5.7 ft.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `5 + \frac{7}{12} \approx 5.58\text{ ft}`
  - EN : 7 inches is 7/12 of a foot, not 0.7 foot.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `customary_units_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : How many ounces are in 3 pounds?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **48**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `customary_units_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A board is 9 feet long. How long is it in inches?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **108**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `customary_units_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A recipe needs 10 quarts of water. How many gallons is that?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5/2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `customary_units_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A trip takes 2 hours 45 minutes. How many minutes is that?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **165**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `customary_units_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A rope is 4 yards long. How long is it in feet?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A board 8 ft 6 in long is cut into 3 equal pieces. How long is each piece, in inches?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **34**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A jug holds 3 gallons. How many quarts is that?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

