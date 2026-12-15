# Fiche de relecture — 67 · `linear_function` — Fonctions affines f(x) = mx + b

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept linear_function
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept linear_function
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept linear_function --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept linear_function --consent
```

## Contenu à relire

### 67 · `linear_function` — Fonctions affines f(x) = mx + b

- EN : Linear functions f(x) = mx + b · ES : Funciones lineales f(x) = mx + b
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : In f(x) = mx + b, b is the starting value and m is how much f changes when x grows by 1. To find x for a given output, solve mx + b = that output.
  - FR : Dans f(x) = mx + b, b est la valeur de départ et m indique de combien f change quand x augmente de 1. Pour trouver x à partir d'une image, résous mx + b = cette image.
  - ES : En f(x) = mx + b, b es el valor inicial y m indica cuánto cambia f cuando x aumenta 1. Para hallar x a partir de un resultado, resuelve mx + b = ese resultado.
- Analogie
  - EN : A taxi: b is the pick-up fee and m is the price per kilometre.
  - FR : Un taxi : b est la prise en charge et m le prix par kilomètre.
  - ES : Un taxi: b es la bajada de bandera y m el precio por kilómetro.
- Exemple
  - EN : f(x) = 3x + 2. For which x is f(x) = 20?
  - FR : f(x) = 3x + 2. Pour quel x a-t-on f(x) = 20 ?
  - ES : f(x) = 3x + 2. ¿Para qué x se cumple f(x) = 20?
- Étape 1 : `3x + 2 = 20`
  - EN : Write the equation.
  - FR : Écris l'équation.
  - ES : Escribe la ecuación.
- Étape 2 : `3x = 18`
  - EN : Subtract 2 from both sides.
  - FR : Soustrais 2 des deux côtés.
  - ES : Resta 2 en los dos lados.
- Étape 3 : `x = 6`
  - EN : Divide by 3: x = 6.
  - FR : Divise par 3 : x = 6.
  - ES : Divide entre 3: x = 6.
- Étape 4 : `f(6) = 3 \times 6 + 2 = 20`
  - EN : Check: f(6) = 3 × 6 + 2 = 20.
  - FR : Vérifie : f(6) = 3 × 6 + 2 = 20.
  - ES : Comprueba: f(6) = 3 × 6 + 2 = 20.
- Piège : ~~`f(20) = 62`~~
  - EN : Computing f(20) instead of solving f(x) = 20.
  - FR : Calculer f(20) au lieu de résoudre f(x) = 20.
  - ES : Calcular f(20) en lugar de resolver f(x) = 20.
- Correction : `3x + 2 = 20 \;\Rightarrow\; x = 6`
  - EN : f(x) = 20 means the output is 20: look for the input x.
  - FR : f(x) = 20 veut dire que l'image vaut 20 : on cherche l'antécédent x.
  - ES : f(x) = 20 significa que el resultado es 20: se busca la x de entrada.
- [ ] Leçon approuvée

#### `linear_function_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : f(x) = 2x + 1. For which x is f(x) = 11? Solve 2x + 1 = 11.
- FR : f(x) = 2x + 1. Pour quel x a-t-on f(x) = 11 ? Résous 2x + 1 = 11.
- ES : f(x) = 2x + 1. ¿Para qué x se cumple f(x) = 11? Resuelve 2x + 1 = 11.
- Réponse attendue : **x = 5**
  - Étape s1 : − 1 → 10
  - Étape s2 : ÷ 2 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `linear_function_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : f(x) = 4x − 3. For which x is f(x) = 25? Solve 4x − 3 = 25.
- FR : f(x) = 4x − 3. Pour quel x a-t-on f(x) = 25 ? Résous 4x − 3 = 25.
- ES : f(x) = 4x − 3. ¿Para qué x se cumple f(x) = 25? Resuelve 4x − 3 = 25.
- Réponse attendue : **x = 7**
  - Étape s1 : + 3 → 28
  - Étape s2 : ÷ 4 → 7
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `linear_function_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : f(x) = −2x + 9. For which x is f(x) = 1? Solve −2x + 9 = 1.
- FR : f(x) = −2x + 9. Pour quel x a-t-on f(x) = 1 ? Résous −2x + 9 = 1.
- ES : f(x) = −2x + 9. ¿Para qué x se cumple f(x) = 1? Resuelve −2x + 9 = 1.
- Réponse attendue : **x = 4**
  - Étape s1 : − 9 → −8
  - Étape s2 : ÷ (−2) → 4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `linear_function_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : f(x) = 6x + 4. For which x is f(x) = 40? Solve 6x + 4 = 40.
- FR : f(x) = 6x + 4. Pour quel x a-t-on f(x) = 40 ? Résous 6x + 4 = 40.
- ES : f(x) = 6x + 4. ¿Para qué x se cumple f(x) = 40? Resuelve 6x + 4 = 40.
- Réponse attendue : **x = 6**
  - Étape s1 : − 4 → 36
  - Étape s2 : ÷ 6 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `linear_function_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : f(x) = 3x − 7. For which x is f(x) = 14? Solve 3x − 7 = 14.
- FR : f(x) = 3x − 7. Pour quel x a-t-on f(x) = 14 ? Résous 3x − 7 = 14.
- ES : f(x) = 3x − 7. ¿Para qué x se cumple f(x) = 14? Resuelve 3x − 7 = 14.
- Réponse attendue : **x = 7**
  - Étape s1 : + 7 → 21
  - Étape s2 : ÷ 3 → 7
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_mk_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A line passes through (1, 2) and (3, 8). What is its slope?
- FR : Une droite passe par (1, 2) et (3, 8). Quelle est sa pente ?
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : f(x) = −3x + 7. What is f(4)?
- FR : f(x) = −3x + 7. Que vaut f(4) ?
- ES : — (repli anglais)
- Réponse attendue : **−5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

