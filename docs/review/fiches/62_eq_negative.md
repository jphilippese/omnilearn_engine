# Fiche de relecture — 62 · `eq_negative` — Équations avec des nombres négatifs

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_negative
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_negative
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_negative --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_negative --consent
```

## Contenu à relire

### 62 · `eq_negative` — Équations avec des nombres négatifs

- EN : Equations with negative numbers · ES : Ecuaciones con números negativos
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : Negative numbers follow the same balance rules, but watch the signs: dividing by a negative number changes the sign.
  - FR : Les nombres négatifs suivent les mêmes règles de la balance, mais attention aux signes : diviser par un nombre négatif change le signe.
  - ES : Los números negativos siguen las mismas reglas de la balanza, pero cuidado con los signos: dividir entre un número negativo cambia el signo.
- Analogie
  - EN : A thermometer: from −2 °C, going down 3 degrees lands on −5 °C.
  - FR : Un thermomètre : à partir de −2 °C, descendre de 3 degrés mène à −5 °C.
  - ES : Un termómetro: desde −2 °C, bajar 3 grados lleva a −5 °C.
- Exemple
  - EN : Solve −3x + 4 = 19.
  - FR : Résous −3x + 4 = 19.
  - ES : Resuelve −3x + 4 = 19.
- Étape 1 : `-3x = 19 - 4 = 15`
  - EN : Subtract 4 from both sides.
  - FR : Soustrais 4 des deux côtés.
  - ES : Resta 4 en los dos lados.
- Étape 2 : `x = \frac{15}{-3}`
  - EN : Divide both sides by −3.
  - FR : Divise les deux côtés par −3.
  - ES : Divide los dos lados entre −3.
- Étape 3 : `x = -5`
  - EN : A positive number divided by a negative number is negative: x = −5.
  - FR : Un positif divisé par un négatif donne un négatif : x = −5.
  - ES : Un positivo dividido entre un negativo da negativo: x = −5.
- Étape 4 : `-3 \times (-5) + 4 = 19`
  - EN : Check: −3 × (−5) + 4 = 15 + 4 = 19.
  - FR : Vérifie : −3 × (−5) + 4 = 15 + 4 = 19.
  - ES : Comprueba: −3 × (−5) + 4 = 15 + 4 = 19.
- Piège : ~~`x = \frac{15}{3} = 5`~~
  - EN : Dividing by 3 instead of −3 and losing the sign.
  - FR : Diviser par 3 au lieu de −3 et perdre le signe.
  - ES : Dividir entre 3 en lugar de −3 y perder el signo.
- Correction : `x = \frac{15}{-3} = -5`
  - EN : Divide by the whole coefficient, sign included.
  - FR : Divise par le coefficient entier, signe compris.
  - ES : Divide entre el coeficiente completo, con su signo.
- [ ] Leçon approuvée

#### `eq_negative_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve −x + 4 = 1.
- FR : Résous −x + 4 = 1.
- ES : Resuelve −x + 4 = 1.
- Réponse attendue : **x = 3**
  - Étape s1 : − 4 → −3
  - Étape s2 : ÷ (−1) → 3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_negative_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve −2x + 5 = 11.
- FR : Résous −2x + 5 = 11.
- ES : Resuelve −2x + 5 = 11.
- Réponse attendue : **x = −3**
  - Étape s1 : − 5 → 6
  - Étape s2 : ÷ (−2) → −3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_negative_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 3x + 10 = 4.
- FR : Résous 3x + 10 = 4.
- ES : Resuelve 3x + 10 = 4.
- Réponse attendue : **x = −2**
  - Étape s1 : − 10 → −6
  - Étape s2 : ÷ 3 → −2
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_negative_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve −4x − 6 = 10.
- FR : Résous −4x − 6 = 10.
- ES : Resuelve −4x − 6 = 10.
- Réponse attendue : **x = −4**
  - Étape s1 : + 6 → 16
  - Étape s2 : ÷ (−4) → −4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_negative_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve 5x + 12 = −3.
- FR : Résous 5x + 12 = −3.
- ES : Resuelve 5x + 12 = −3.
- Réponse attendue : **x = −3**
  - Étape s1 : − 12 → −15
  - Étape s2 : ÷ 5 → −3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_b_mk_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Solve −4x + 9 = −7. What is x?
- FR : Résous −4x + 9 = −7. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

