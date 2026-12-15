# Fiche de relecture — 44 · `percent` — Pourcentages

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 7 (brouillons : 7, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept percent
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept percent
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept percent --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept percent --consent
```

## Contenu à relire

### 44 · `percent` — Pourcentages

- EN : Percentages · ES : Porcentajes
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : A percentage is a fraction out of 100: 30 % = 30/100 = 0.3. Taking 30 % of a number means multiplying it by 0.3.
  - FR : Un pourcentage est une fraction sur 100 : 30 % = 30/100 = 0,3. Prendre 30 % d'un nombre, c'est le multiplier par 0,3.
  - ES : Un porcentaje es una fracción sobre 100: 30 % = 30/100 = 0,3. Tomar el 30 % de un número es multiplicarlo por 0,3.
- Analogie
  - EN : A battery at 60 %: out of 100 small squares, 60 are full.
  - FR : Une batterie à 60 % : sur 100 petits carrés, 60 sont pleins.
  - ES : Una batería al 60 %: de 100 cuadritos, 60 están llenos.
- Exemple
  - EN : 30 % of a number n is 12. Find n. Solve 0.3n = 12.
  - FR : 30 % d'un nombre n valent 12. Trouve n. Résous 0,3n = 12.
  - ES : El 30 % de un número n es 12. Halla n. Resuelve 0,3n = 12.
- Étape 1 : `30\,\% = \frac{30}{100} = 0.3`
  - EN : Write 30 % as a decimal: 30/100 = 0.3.
  - FR : Écris 30 % en décimal : 30/100 = 0,3.
  - ES : Escribe 30 % como decimal: 30/100 = 0,3.
- Étape 2 : `0.3n = 12`
  - EN : Write the equation.
  - FR : Écris l'équation.
  - ES : Escribe la ecuación.
- Étape 3 : `n = \frac{12}{0.3} = 40`
  - EN : Divide both sides by 0.3: n = 40.
  - FR : Divise les deux membres par 0,3 : n = 40.
  - ES : Divide los dos miembros entre 0,3: n = 40.
- Étape 4 : `0.3 \times 40 = 12`
  - EN : Check: 30 % of 40 is 12.
  - FR : Vérifie : 30 % de 40 font 12.
  - ES : Comprueba: el 30 % de 40 es 12.
- Piège : ~~`30n = 12`~~
  - EN : Using 30 instead of 0.3 in the calculation.
  - FR : Utiliser 30 au lieu de 0,3 dans le calcul.
  - ES : Usar 30 en lugar de 0,3 en el cálculo.
- Correction : `0.3n = 12`
  - EN : Always divide the percentage by 100 first: 30 % = 0.3.
  - FR : Divise toujours le pourcentage par 100 d'abord : 30 % = 0,3.
  - ES : Divide siempre primero el porcentaje entre 100: 30 % = 0,3.
- [ ] Leçon approuvée

#### `percent_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : 10 % of n is 7. Solve 0.1n = 7.
- FR : 10 % de n valent 7. Résous 0,1n = 7.
- ES : El 10 % de n es 7. Resuelve 0,1n = 7.
- Réponse attendue : **n = 70**
  - Étape s1 : ÷ 0.1 → 70
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : 20 % of a number n is 15. Solve 0.2n = 15.
- FR : 20 % d'un nombre n valent 15. Résous 0,2n = 15.
- ES : El 20 % de un número n es 15. Resuelve 0,2n = 15.
- Réponse attendue : **n = 75**
  - Étape s1 : ÷ 0.2 → 75
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : After a 25 % discount, a coat costs 60 €. Find the original price p. Solve 0.75p = 60.
- FR : Après une remise de 25 %, un manteau coûte 60 €. Trouve le prix initial p. Résous 0,75p = 60.
- ES : Tras un descuento del 25 %, un abrigo cuesta 60 €. Halla el precio original p. Resuelve 0,75p = 60.
- Réponse attendue : **p = 80**
  - Étape s1 : ÷ 0.75 → 80
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A price rises by 20 % to 54 €. Find the old price p. Solve 1.2p = 54.
- FR : Un prix augmente de 20 % et passe à 54 €. Trouve l'ancien prix p. Résous 1,2p = 54.
- ES : Un precio sube un 20 % hasta 54 €. Halla el precio anterior p. Resuelve 1,2p = 54.
- Réponse attendue : **p = 45**
  - Étape s1 : ÷ 1.2 → 45
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : 40 % of n is 18. Solve 0.4n = 18.
- FR : 40 % de n valent 18. Résous 0,4n = 18.
- ES : El 40 % de n es 18. Resuelve 0,4n = 18.
- Réponse attendue : **n = 45**
  - Étape s1 : ÷ 0.4 → 45
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_ar_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A $60 jacket is on sale for 25% off. What is the sale price?
- FR : Une veste à 60 $ est soldée à −25 %. Quel est le prix soldé ?
- ES : — (repli anglais)
- Réponse attendue : **45**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A meal costs $80. You add a 15% tip. What is the total?
- FR : Un repas coûte 80 $. Tu ajoutes 15 % de pourboire. Quel est le total ?
- ES : — (repli anglais)
- Réponse attendue : **92**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

