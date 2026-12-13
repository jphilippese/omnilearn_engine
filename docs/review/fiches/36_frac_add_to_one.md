# Fiche de relecture — 36 · `frac_add_to_one` — Compléter jusqu'à l'unité

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_add_to_one
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_add_to_one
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_add_to_one --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_add_to_one --consent
```

## Contenu à relire

### 36 · `frac_add_to_one` — Compléter jusqu'à l'unité

- EN : Making a whole · ES : Completar la unidad
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : A whole is all the parts together: 7/7 = 1. To complete the whole, count the missing parts.
  - FR : Un tout, ce sont toutes les parts réunies : 7/7 = 1. Pour compléter le tout, compte les parts qui manquent.
  - ES : Un todo son todas las partes juntas: 7/7 = 1. Para completar el todo, cuenta las partes que faltan.
- Analogie
  - EN : A box of 6 eggs holds 4 eggs: 2 more eggs fill it. 4/6 + 2/6 = 6/6 = 1 full box.
  - FR : Une boîte de 6 œufs en contient 4 : 2 œufs de plus la remplissent. 4/6 + 2/6 = 6/6 = 1 boîte pleine.
  - ES : Una caja de 6 huevos tiene 4: con 2 huevos más se llena. 4/6 + 2/6 = 6/6 = 1 caja llena.
- Exemple
  - EN : A tank is 3/7 full. How much is needed to fill it?
  - FR : Une cuve est remplie aux 3/7. Combien faut-il ajouter pour la remplir ?
  - ES : Un depósito está lleno en 3/7. ¿Cuánto falta para llenarlo?
- Étape 1 : `1 = \frac{7}{7}`
  - EN : Full means 7/7.
  - FR : Pleine, c'est 7/7.
  - ES : Lleno significa 7/7.
- Étape 2 : `7 - 3 = 4`
  - EN : Missing parts: 7 − 3 = 4.
  - FR : Parts manquantes : 7 − 3 = 4.
  - ES : Partes que faltan: 7 − 3 = 4.
- Étape 3 : `\frac{3}{7} + \frac{4}{7} = \frac{7}{7} = 1`
  - EN : We need 4/7 more: 3/7 + 4/7 = 7/7 = 1.
  - FR : Il faut encore 4/7 : 3/7 + 4/7 = 7/7 = 1.
  - ES : Faltan 4/7: 3/7 + 4/7 = 7/7 = 1.
- Piège : ~~`1 - \frac{3}{7} = 4`~~
  - EN : Forgetting the denominator: 1 − 3/7 is not 4.
  - FR : Oublier le dénominateur : 1 − 3/7, ce n'est pas 4.
  - ES : Olvidar el denominador: 1 − 3/7 no es 4.
- Correction : `1 - \frac{3}{7} = \frac{4}{7}`
  - EN : The answer is a number of sevenths: 4/7.
  - FR : La réponse est un nombre de septièmes : 4/7.
  - ES : La respuesta es un número de séptimos: 4/7.
- [ ] Leçon approuvée

#### `frac_add_to_one_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : 1/4 of the cake is eaten and 3/4 is left. Add them: how much cake was there?
- FR : 1/4 du gâteau est mangé et il en reste 3/4. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 1/4 del pastel y quedan 3/4. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_to_one_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 2/5 of the cake is eaten and 3/5 is left. Add them: how much cake was there?
- FR : 2/5 du gâteau est mangé et il en reste 3/5. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 2/5 del pastel y quedan 3/5. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_to_one_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 3/8 of the cake is eaten and 5/8 is left. Add them: how much cake was there?
- FR : 3/8 du gâteau est mangé et il en reste 5/8. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 3/8 del pastel y quedan 5/8. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_to_one_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : 5/6 of the cake is eaten and 1/6 is left. Add them: how much cake was there?
- FR : 5/6 du gâteau est mangé et il en reste 1/6. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 5/6 del pastel y quedan 1/6. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_to_one_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : 1/3 of the cake is eaten and 2/3 is left. Add them: how much cake was there?
- FR : 1/3 du gâteau est mangé et il en reste 2/3. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 1/3 del pastel y quedan 2/3. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

