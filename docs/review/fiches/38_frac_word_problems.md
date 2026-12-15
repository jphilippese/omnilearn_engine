# Fiche de relecture — 38 · `frac_word_problems` — Problèmes avec des fractions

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_word_problems
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_word_problems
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_word_problems --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_word_problems --consent
```

## Contenu à relire

### 38 · `frac_word_problems` — Problèmes avec des fractions

- EN : Fraction word problems · ES : Problemas con fracciones
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : Read the story, find the whole and the parts, then choose the operation: putting together means adding, taking away means subtracting.
  - FR : Lis l'histoire, trouve le tout et les parts, puis choisis l'opération : réunir, c'est additionner ; enlever, c'est soustraire.
  - ES : Lee la historia, busca el todo y las partes y elige la operación: juntar es sumar; quitar es restar.
- Analogie
  - EN : Be a detective: first find the clues (the fractions), then decide what happens to them.
  - FR : Sois détective : trouve d'abord les indices (les fractions), puis décide ce qui leur arrive.
  - ES : Sé detective: primero busca las pistas (las fracciones) y luego decide qué les pasa.
- Exemple
  - EN : Sam walks 1/4 of a path before lunch and 3/8 after lunch. What part of the path has he walked?
  - FR : Sam parcourt 1/4 d'un chemin avant le déjeuner et 3/8 après. Quelle part du chemin a-t-il parcourue ?
  - ES : Sam recorre 1/4 de un camino antes de comer y 3/8 después. ¿Qué parte del camino ha recorrido?
- Étape 1 : `\frac{1}{4} + \frac{3}{8}`
  - EN : Clues: 1/4 and 3/8 of the same path. He walks both parts: we add.
  - FR : Indices : 1/4 et 3/8 du même chemin. Il parcourt les deux : on additionne.
  - ES : Pistas: 1/4 y 3/8 del mismo camino. Recorre las dos partes: sumamos.
- Étape 2 : `\frac{1}{4} = \frac{2}{8}`
  - EN : Common denominator 8: 1/4 = 2/8.
  - FR : Dénominateur commun 8 : 1/4 = 2/8.
  - ES : Denominador común 8: 1/4 = 2/8.
- Étape 3 : `\frac{2}{8} + \frac{3}{8} = \frac{5}{8}`
  - EN : 2/8 + 3/8 = 5/8.
  - FR : 2/8 + 3/8 = 5/8.
  - ES : 2/8 + 3/8 = 5/8.
- Étape 4
  - EN : Answer with a sentence: Sam has walked 5/8 of the path.
  - FR : Réponds par une phrase : Sam a parcouru les 5/8 du chemin.
  - ES : Responde con una frase: Sam ha recorrido 5/8 del camino.
- Piège : ~~`\frac{1}{4} + \frac{3}{8} = \frac{4}{12}`~~
  - EN : Adding the fractions before giving them the same denominator.
  - FR : Additionner les fractions avant de leur donner le même dénominateur.
  - ES : Sumar las fracciones antes de darles el mismo denominador.
- Correction : `\frac{2}{8} + \frac{3}{8} = \frac{5}{8}`
  - EN : Same denominator first, then add the tops, and check that the answer makes sense in the story.
  - FR : D'abord le même dénominateur, ensuite on additionne les nombres du haut, puis on vérifie que la réponse a du sens dans l'histoire.
  - ES : Primero el mismo denominador, luego suma los de arriba y comprueba que la respuesta tiene sentido en la historia.
- [ ] Leçon approuvée

#### `frac_word_problems_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Ana eats 1/4 of a pizza and Ben eats 1/3. What fraction of the pizza did they eat?
- FR : Ana mange 1/4 d'une pizza et Ben 1/3. Quelle fraction de la pizza ont-ils mangée ?
- ES : Ana come 1/4 de una pizza y Ben 1/3. ¿Qué fracción de la pizza comieron?
- Réponse attendue : **7/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_word_problems_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Léa paints 1/2 of a fence in the morning and 1/6 in the afternoon. How much is painted?
- FR : Léa peint 1/2 d'une clôture le matin et 1/6 l'après-midi. Quelle part est peinte ?
- ES : Lea pinta 1/2 de una valla por la mañana y 1/6 por la tarde. ¿Qué parte está pintada?
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_word_problems_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A tank is 1/3 full. We add 1/6 of a tank. How full is it now?
- FR : Une cuve est remplie au 1/3. On ajoute 1/6 de cuve. Quelle part est remplie maintenant ?
- ES : Un depósito está lleno en 1/3. Añadimos 1/6 de depósito. ¿Qué parte está llena ahora?
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_word_problems_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Tom walks 1/2 km, then 1/4 km. How many kilometres did he walk?
- FR : Tom marche 1/2 km, puis 1/4 km. Combien de kilomètres a-t-il parcourus ?
- ES : Tom camina 1/2 km y luego 1/4 km. ¿Cuántos kilómetros caminó?
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_word_problems_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : A recipe uses 2/3 of a cup of flour and 1/4 of a cup of sugar. How many cups in all?
- FR : Une recette utilise 2/3 de tasse de farine et 1/4 de tasse de sucre. Combien de tasses en tout ?
- ES : Una receta usa 2/3 de taza de harina y 1/4 de taza de azúcar. ¿Cuántas tazas en total?
- Réponse attendue : **11/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_ar_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Of 36 recruits, 3/4 pass the run test. How many pass?
- FR : Sur 36 recrues, les 3/4 réussissent l’épreuve de course. Combien réussissent ?
- ES : — (repli anglais)
- Réponse attendue : **27**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

