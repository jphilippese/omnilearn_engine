# Fiche de relecture — 40 · `ratio_proportion` — Rapports et proportions

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 8 (brouillons : 8, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ratio_proportion
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ratio_proportion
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ratio_proportion --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ratio_proportion --consent
```

## Contenu à relire

### 40 · `ratio_proportion` — Rapports et proportions

- EN : Ratios and proportions · ES : Razones y proporciones
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : A proportion says that two ratios are equal: a/b = c/d. To find a missing value, multiply both sides to get it alone.
  - FR : Une proportion dit que deux rapports sont égaux : a/b = c/d. Pour trouver une valeur manquante, multiplie les deux membres pour l'isoler.
  - ES : Una proporción dice que dos razones son iguales: a/b = c/d. Para hallar un valor que falta, multiplica los dos miembros para dejarlo solo.
- Analogie
  - EN : A recipe for 4 people made for 8: every ingredient is multiplied by the same number, 2.
  - FR : Une recette pour 4 personnes préparée pour 8 : chaque ingrédient est multiplié par le même nombre, 2.
  - ES : Una receta para 4 personas preparada para 8: cada ingrediente se multiplica por el mismo número, 2.
- Exemple
  - EN : A drink uses 2 L of syrup for 5 L of water. How much syrup s for 15 L of water? Solve s/15 = 2/5.
  - FR : Une boisson utilise 2 L de sirop pour 5 L d'eau. Combien de sirop s pour 15 L d'eau ? Résous s/15 = 2/5.
  - ES : Una bebida usa 2 L de jarabe por 5 L de agua. ¿Cuánto jarabe s para 15 L de agua? Resuelve s/15 = 2/5.
- Étape 1 : `\frac{s}{15} = \frac{2}{5}`
  - EN : Write the proportion with the unknown on top.
  - FR : Écris la proportion avec l'inconnue en haut.
  - ES : Escribe la proporción con la incógnita arriba.
- Étape 2 : `s = \frac{2}{5} \times 15`
  - EN : Multiply both sides by 15.
  - FR : Multiplie les deux membres par 15.
  - ES : Multiplica los dos miembros por 15.
- Étape 3 : `s = \frac{30}{5} = 6`
  - EN : 2 × 15 = 30, then 30 ÷ 5 = 6.
  - FR : 2 × 15 = 30, puis 30 ÷ 5 = 6.
  - ES : 2 × 15 = 30 y luego 30 ÷ 5 = 6.
- Étape 4 : `\frac{6}{15} = \frac{2}{5}`
  - EN : Check: 6/15 = 2/5. You need 6 L of syrup.
  - FR : Vérifie : 6/15 = 2/5. Il faut 6 L de sirop.
  - ES : Comprueba: 6/15 = 2/5. Hacen falta 6 L de jarabe.
- Piège : ~~`s = 2 + 10 = 12`~~
  - EN : Adding instead of multiplying: water goes from 5 to 15, so adding 10 to the syrup.
  - FR : Additionner au lieu de multiplier : l'eau passe de 5 à 15, alors on ajoute 10 au sirop.
  - ES : Sumar en lugar de multiplicar: el agua pasa de 5 a 15, así que se suma 10 al jarabe.
- Correction : `s = 2 \times 3 = 6`
  - EN : Proportions work by multiplying: the water is multiplied by 3, so the syrup is multiplied by 3.
  - FR : Les proportions fonctionnent par multiplication : l'eau est multipliée par 3, donc le sirop aussi.
  - ES : Las proporciones funcionan multiplicando: el agua se multiplica por 3, así que el jarabe también.
- [ ] Leçon approuvée

#### `ratio_proportion_place` · PLACEMENT · STEP_SOLVER · brouillon

- EN : Solve x/10 = 3/5.
- FR : Résous x/10 = 3/5.
- ES : Resuelve x/10 = 3/5.
- Réponse attendue : **x = 6**
  - Étape s1 : × 10 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_proportion_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve x/6 = 2/3.
- FR : Résous x/6 = 2/3.
- ES : Resuelve x/6 = 2/3.
- Réponse attendue : **x = 4**
  - Étape s1 : × 6 → 4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_proportion_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A recipe uses 6 eggs for 8 people. Solve x/4 = 6/8 to find the eggs needed for 4 people.
- FR : Une recette utilise 6 œufs pour 8 personnes. Résous x/4 = 6/8 pour trouver les œufs nécessaires pour 4 personnes.
- ES : Una receta usa 6 huevos para 8 personas. Resuelve x/4 = 6/8 para hallar los huevos para 4 personas.
- Réponse attendue : **x = 3**
  - Étape s1 : × 4 → 3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_proportion_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : 3 out of 5 students walk to school. In a school of 20 students, how many walk? Solve x/20 = 3/5.
- FR : 3 élèves sur 5 vont à l'école à pied. Dans une école de 20 élèves, combien y vont à pied ? Résous x/20 = 3/5.
- ES : 3 de cada 5 alumnos van a pie a la escuela. En una escuela de 20 alumnos, ¿cuántos van a pie? Resuelve x/20 = 3/5.
- Réponse attendue : **x = 12**
  - Étape s1 : × 20 → 12
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_proportion_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : 4 out of 5 seeds sprout. How many of 15 seeds sprout? Solve x/15 = 4/5.
- FR : 4 graines sur 5 germent. Combien de graines germent sur 15 ? Résous x/15 = 4/5.
- ES : 4 de cada 5 semillas germinan. ¿Cuántas de 15 semillas germinan? Resuelve x/15 = 4/5.
- Réponse attendue : **x = 12**
  - Étape s1 : × 15 → 12
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_proportion_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve x/9 = 2/3.
- FR : Résous x/9 = 2/3.
- ES : Resuelve x/9 = 2/3.
- Réponse attendue : **x = 6**
  - Étape s1 : × 9 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_ar_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A recipe uses 3 cups of flour for 2 cups of milk. How many cups of flour go with 8 cups of milk?
- FR : Une recette utilise 3 tasses de farine pour 2 tasses de lait. Combien de tasses de farine pour 8 tasses de lait ?
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : The ratio of boys to girls in a class of 36 is 4 : 5. How many girls are in the class?
- FR : Dans une classe de 36 élèves, le rapport garçons/filles est 4 : 5. Combien y a-t-il de filles ?
- ES : — (repli anglais)
- Réponse attendue : **20**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

