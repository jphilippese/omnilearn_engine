# Fiche de relecture — 10 · `frac_represent` — Représenter une fraction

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_represent
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_represent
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_represent --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_represent --consent
```

## Contenu à relire

### 10 · `frac_represent` — Représenter une fraction

- EN : Representing fractions · ES : Representar una fracción
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : A fraction names equal parts of one whole: the bottom number says how many equal parts, the top number says how many we take.
  - FR : Une fraction désigne des parts égales d'un tout : le nombre du bas dit en combien de parts égales on coupe, le nombre du haut dit combien on en prend.
  - ES : Una fracción nombra partes iguales de un todo: el número de abajo dice en cuántas partes iguales se corta y el de arriba cuántas se toman.
- Analogie
  - EN : Cut a cake into 4 equal slices and eat 3 of them: you have eaten 3/4 of the cake.
  - FR : Coupe un gâteau en 4 parts égales et manges-en 3 : tu as mangé les 3/4 du gâteau.
  - ES : Corta un pastel en 4 trozos iguales y cómete 3: te has comido 3/4 del pastel.
- Exemple
  - EN : Show 2/5 of a chocolate bar.
  - FR : Montre les 2/5 d'une tablette de chocolat.
  - ES : Muestra 2/5 de una tableta de chocolate.
- Étape 1
  - EN : Look at the bottom number, 5: cut the bar into 5 equal parts.
  - FR : Regarde le nombre du bas, 5 : coupe la tablette en 5 parts égales.
  - ES : Mira el número de abajo, 5: corta la tableta en 5 partes iguales.
- Étape 2
  - EN : Look at the top number, 2: colour 2 of these parts.
  - FR : Regarde le nombre du haut, 2 : colorie 2 de ces parts.
  - ES : Mira el número de arriba, 2: colorea 2 de esas partes.
- Étape 3 : `\frac{2}{5}`
  - EN : 2 coloured parts out of 5 equal parts: that is 2/5 of the bar.
  - FR : 2 parts coloriées sur 5 parts égales : ce sont les 2/5 de la tablette.
  - ES : 2 partes coloreadas de 5 partes iguales: son 2/5 de la tableta.
- Piège
  - EN : Cutting the bar into parts of different sizes.
  - FR : Couper la tablette en parts de tailles différentes.
  - ES : Cortar la tableta en partes de tamaños distintos.
- Correction
  - EN : All the parts must be the same size, otherwise it is not a fraction of the bar.
  - FR : Toutes les parts doivent avoir la même taille, sinon ce n'est pas une fraction de la tablette.
  - ES : Todas las partes deben tener el mismo tamaño; si no, no es una fracción de la tableta.
- [ ] Leçon approuvée

#### `frac_represent_place` · PLACEMENT · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 1/4.
- FR : Découpe la forme en parts égales et colorie 1/4.
- ES : Divide la figura en partes iguales y colorea 1/4.
- Réponse attendue : **1/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_represent_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 1/2.
- FR : Découpe la forme en parts égales et colorie 1/2.
- ES : Divide la figura en partes iguales y colorea 1/2.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_represent_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A chocolate bar is cut into equal pieces. Show 3/4 of the bar.
- FR : Une tablette de chocolat est coupée en parts égales. Montre les 3/4 de la tablette.
- ES : Una tableta de chocolate se corta en partes iguales. Muestra 3/4 de la tableta.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_represent_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A pizza is shared fairly. Show 2/3 of the pizza.
- FR : Une pizza est partagée équitablement. Montre les 2/3 de la pizza.
- ES : Una pizza se reparte en partes iguales. Muestra 2/3 de la pizza.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_represent_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 3/5.
- FR : Découpe la forme en parts égales et colorie 3/5.
- ES : Divide la figura en partes iguales y colorea 3/5.
- Réponse attendue : **3/5**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_represent_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 2/6.
- FR : Découpe la forme en parts égales et colorie 2/6.
- ES : Divide la figura en partes iguales y colorea 2/6.
- Réponse attendue : **2/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

