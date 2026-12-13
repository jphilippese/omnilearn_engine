# Fiche de relecture — 20 · `frac_equivalent` — Fractions équivalentes

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 7 (brouillons : 7, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_equivalent
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_equivalent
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_equivalent --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_equivalent --consent
```

## Contenu à relire

### 20 · `frac_equivalent` — Fractions équivalentes

- EN : Equivalent fractions · ES : Fracciones equivalentes
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : Equivalent fractions show the same amount with a different number of parts: multiply (or divide) the top and the bottom by the same number.
  - FR : Des fractions équivalentes montrent la même quantité avec un nombre de parts différent : on multiplie (ou on divise) le haut et le bas par le même nombre.
  - ES : Las fracciones equivalentes muestran la misma cantidad con otro número de partes: se multiplica (o divide) arriba y abajo por el mismo número.
- Analogie
  - EN : Half a pizza cut into 2 big slices or into 4 smaller slices is still the same amount of pizza.
  - FR : Une demi-pizza coupée en 2 grandes parts ou en 4 plus petites, c'est toujours la même quantité de pizza.
  - ES : Media pizza cortada en 2 trozos grandes o en 4 más pequeños sigue siendo la misma cantidad de pizza.
- Exemple
  - EN : Write 2/3 with 9 equal parts.
  - FR : Écris 2/3 avec 9 parts égales.
  - ES : Escribe 2/3 con 9 partes iguales.
- Étape 1 : `3 \times 3 = 9`
  - EN : We go from 3 parts to 9 parts: 3 × 3 = 9. Each part is cut into 3.
  - FR : On passe de 3 parts à 9 parts : 3 × 3 = 9. Chaque part est coupée en 3.
  - ES : Pasamos de 3 partes a 9 partes: 3 × 3 = 9. Cada parte se corta en 3.
- Étape 2 : `2 \times 3 = 6`
  - EN : Multiply the top by 3 as well: 2 × 3 = 6.
  - FR : Multiplie aussi le haut par 3 : 2 × 3 = 6.
  - ES : Multiplica también el de arriba por 3: 2 × 3 = 6.
- Étape 3 : `\frac{2}{3} = \frac{2 \times 3}{3 \times 3} = \frac{6}{9}`
  - EN : So 2/3 = 6/9: the same amount, with smaller parts.
  - FR : Donc 2/3 = 6/9 : la même quantité, avec des parts plus petites.
  - ES : Así que 2/3 = 6/9: la misma cantidad, con partes más pequeñas.
- Piège : ~~`\frac{2+1}{3+1} = \frac{3}{4}`~~
  - EN : Adding the same number to the top and the bottom: 2/3 is not equal to 3/4.
  - FR : Ajouter le même nombre en haut et en bas : 2/3 n'est pas égal à 3/4.
  - ES : Sumar el mismo número arriba y abajo: 2/3 no es igual a 3/4.
- Correction : `\frac{2 \times 3}{3 \times 3} = \frac{6}{9}`
  - EN : Always multiply (or divide) the top and the bottom by the same number.
  - FR : Multiplie (ou divise) toujours le haut et le bas par le même nombre.
  - ES : Multiplica (o divide) siempre arriba y abajo por el mismo número.
- [ ] Leçon approuvée

#### `frac_equivalent_place` · PLACEMENT · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 1/2 using 6 equal parts.
- FR : Construis une fraction égale à 1/2 avec 6 parts égales.
- ES : Construye una fracción igual a 1/2 con 6 partes iguales.
- Réponse attendue : **3/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_equivalent_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 1/3 using 6 equal parts.
- FR : Construis une fraction égale à 1/3 avec 6 parts égales.
- ES : Construye una fracción igual a 1/3 con 6 partes iguales.
- Réponse attendue : **2/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_equivalent_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Half of the garden is planted. Show the same amount using 4 equal parts.
- FR : La moitié du jardin est plantée. Montre la même quantité avec 4 parts égales.
- ES : La mitad del jardín está plantada. Muestra la misma cantidad con 4 partes iguales.
- Réponse attendue : **2/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_equivalent_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 2/3 using 6 equal parts.
- FR : Construis une fraction égale à 2/3 avec 6 parts égales.
- ES : Construye una fracción igual a 2/3 con 6 partes iguales.
- Réponse attendue : **4/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_equivalent_003` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 3/4 using 8 equal parts.
- FR : Construis une fraction égale à 3/4 avec 8 parts égales.
- ES : Construye una fracción igual a 3/4 con 8 partes iguales.
- Réponse attendue : **6/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_equivalent_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 3/4 using 12 equal parts.
- FR : Construis une fraction égale à 3/4 avec 12 parts égales.
- ES : Construye una fracción igual a 3/4 con 12 partes iguales.
- Réponse attendue : **9/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_equivalent_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 2/5 using 10 equal parts.
- FR : Construis une fraction égale à 2/5 avec 10 parts égales.
- ES : Construye una fracción igual a 2/5 con 10 partes iguales.
- Réponse attendue : **4/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

