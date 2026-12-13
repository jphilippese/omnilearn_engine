# Fiche de relecture — 27 · `frac_add_like` — Additionner des fractions de même dénominateur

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_add_like
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_add_like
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_add_like --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_add_like --consent
```

## Contenu à relire

### 27 · `frac_add_like` — Additionner des fractions de même dénominateur

- EN : Adding fractions with the same denominator · ES : Sumar fracciones con el mismo denominador
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : When the parts are the same size (same denominator), add the tops and keep the bottom.
  - FR : Quand les parts ont la même taille (même dénominateur), on additionne les nombres du haut et on garde celui du bas.
  - ES : Cuando las partes son del mismo tamaño (mismo denominador), se suman los de arriba y se conserva el de abajo.
- Analogie
  - EN : 2 slices plus 3 slices of the same pizza make 5 slices: the slices did not change size.
  - FR : 2 parts plus 3 parts de la même pizza font 5 parts : les parts n'ont pas changé de taille.
  - ES : 2 trozos más 3 trozos de la misma pizza son 5 trozos: los trozos no cambiaron de tamaño.
- Exemple
  - EN : Mia reads 2/7 of a book on Monday and 3/7 on Tuesday. How much has she read?
  - FR : Mia lit 2/7 d'un livre lundi et 3/7 mardi. Quelle part a-t-elle lue ?
  - ES : Mía lee 2/7 de un libro el lunes y 3/7 el martes. ¿Qué parte ha leído?
- Étape 1
  - EN : Same denominator, 7: the parts are the same size.
  - FR : Même dénominateur, 7 : les parts ont la même taille.
  - ES : Mismo denominador, 7: las partes son del mismo tamaño.
- Étape 2 : `2 + 3 = 5`
  - EN : Add the tops: 2 + 3 = 5.
  - FR : Additionne les nombres du haut : 2 + 3 = 5.
  - ES : Suma los de arriba: 2 + 3 = 5.
- Étape 3 : `\frac{2}{7} + \frac{3}{7} = \frac{5}{7}`
  - EN : Keep the bottom: she has read 5/7 of the book.
  - FR : Garde celui du bas : elle a lu les 5/7 du livre.
  - ES : Conserva el de abajo: ha leído 5/7 del libro.
- Piège : ~~`\frac{2}{7} + \frac{3}{7} = \frac{5}{14}`~~
  - EN : Adding the bottoms too.
  - FR : Additionner aussi les nombres du bas.
  - ES : Sumar también los de abajo.
- Correction : `\frac{2}{7} + \frac{3}{7} = \frac{5}{7}`
  - EN : The size of the parts does not change: keep the denominator 7.
  - FR : La taille des parts ne change pas : garde le dénominateur 7.
  - ES : El tamaño de las partes no cambia: conserva el denominador 7.
- [ ] Leçon approuvée

#### `frac_add_like_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Add 1/4 + 2/4 on the model.
- FR : Additionne 1/4 + 2/4 sur le modèle.
- ES : Suma 1/4 + 2/4 en el modelo.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_like_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Tom paints 1/5 of a fence, then 2/5 more. How much is painted?
- FR : Tom peint 1/5 d'une clôture, puis encore 2/5. Quelle part est peinte ?
- ES : Tom pinta 1/5 de una valla y luego 2/5 más. ¿Cuánto está pintado?
- Réponse attendue : **3/5**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_like_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A pizza has 8 slices. Ana eats 2/8 and Ben eats 3/8. How much did they eat?
- FR : Une pizza a 8 parts. Ana mange 2/8 et Ben 3/8. Quelle part ont-ils mangée ?
- ES : Una pizza tiene 8 porciones. Ana come 2/8 y Ben 3/8. ¿Cuánto comieron?
- Réponse attendue : **5/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_like_003` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Add 1/6 + 4/6 on the model.
- FR : Additionne 1/6 + 4/6 sur le modèle.
- ES : Suma 1/6 + 4/6 en el modelo.
- Réponse attendue : **5/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_like_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Add 3/10 + 4/10 on the model.
- FR : Additionne 3/10 + 4/10 sur le modèle.
- ES : Suma 3/10 + 4/10 en el modelo.
- Réponse attendue : **7/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_like_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Add 2/7 + 3/7 on the model.
- FR : Additionne 2/7 + 3/7 sur le modèle.
- ES : Suma 2/7 + 3/7 en el modelo.
- Réponse attendue : **5/7**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

