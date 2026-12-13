# Fiche de relecture — 22 · `frac_compare` — Comparer des fractions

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_compare
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_compare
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_compare --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_compare --consent
```

## Contenu à relire

### 22 · `frac_compare` — Comparer des fractions

- EN : Comparing fractions · ES : Comparar fracciones
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : To compare two fractions, write them with the same number of parts (the same denominator), then compare the tops.
  - FR : Pour comparer deux fractions, écris-les avec le même nombre de parts (le même dénominateur), puis compare les nombres du haut.
  - ES : Para comparar dos fracciones, escríbelas con el mismo número de partes (el mismo denominador) y compara los números de arriba.
- Analogie
  - EN : It is hard to compare 2 big slices with 3 small slices: cut everything the same size, then just count.
  - FR : Difficile de comparer 2 grandes parts et 3 petites : coupe tout à la même taille, puis compte.
  - ES : Es difícil comparar 2 trozos grandes con 3 pequeños: córtalo todo del mismo tamaño y luego cuenta.
- Exemple
  - EN : Which is bigger: 3/5 or 2/3?
  - FR : Qui est le plus grand : 3/5 ou 2/3 ?
  - ES : ¿Cuál es mayor: 3/5 o 2/3?
- Étape 1 : `5 \times 3 = 15`
  - EN : Find a number of parts that works for both: 5 × 3 = 15.
  - FR : Trouve un nombre de parts qui convient aux deux : 5 × 3 = 15.
  - ES : Busca un número de partes que sirva para las dos: 5 × 3 = 15.
- Étape 2 : `\frac{3}{5} = \frac{3 \times 3}{5 \times 3} = \frac{9}{15}`
  - EN : 3/5 = 9/15.
  - FR : 3/5 = 9/15.
  - ES : 3/5 = 9/15.
- Étape 3 : `\frac{2}{3} = \frac{2 \times 5}{3 \times 5} = \frac{10}{15}`
  - EN : 2/3 = 10/15.
  - FR : 2/3 = 10/15.
  - ES : 2/3 = 10/15.
- Étape 4 : `\frac{10}{15} > \frac{9}{15}`
  - EN : 10 parts is more than 9 parts of the same size: 2/3 is bigger than 3/5.
  - FR : 10 parts, c'est plus que 9 parts de même taille : 2/3 est plus grand que 3/5.
  - ES : 10 partes son más que 9 partes del mismo tamaño: 2/3 es mayor que 3/5.
- Piège : ~~`\frac{1}{8} > \frac{1}{4}`~~
  - EN : Thinking that 1/8 is bigger than 1/4 because 8 is bigger than 4.
  - FR : Croire que 1/8 est plus grand que 1/4 parce que 8 est plus grand que 4.
  - ES : Creer que 1/8 es mayor que 1/4 porque 8 es mayor que 4.
- Correction : `\frac{1}{8} < \frac{1}{4}`
  - EN : The more parts you cut, the smaller each part: 1/8 is smaller than 1/4.
  - FR : Plus on coupe de parts, plus chaque part est petite : 1/8 est plus petit que 1/4.
  - ES : Cuantas más partes cortas, más pequeña es cada una: 1/8 es menor que 1/4.
- [ ] Leçon approuvée

#### `frac_compare_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : To compare 1/2 and 3/8, first write 1/2 with 8 equal parts.
- FR : Pour comparer 1/2 et 3/8, écris d'abord 1/2 avec 8 parts égales.
- ES : Para comparar 1/2 y 3/8, escribe primero 1/2 con 8 partes iguales.
- Réponse attendue : **4/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_compare_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : To compare 2/3 and 3/4, first write 2/3 with 12 equal parts.
- FR : Pour comparer 2/3 et 3/4, écris d'abord 2/3 avec 12 parts égales.
- ES : Para comparar 2/3 y 3/4, escribe primero 2/3 con 12 partes iguales.
- Réponse attendue : **8/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_compare_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : To compare 3/4 and 5/8, first write 3/4 with 8 equal parts.
- FR : Pour comparer 3/4 et 5/8, écris d'abord 3/4 avec 8 parts égales.
- ES : Para comparar 3/4 y 5/8, escribe primero 3/4 con 8 partes iguales.
- Réponse attendue : **6/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_compare_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : To compare 2/5 and 3/10, first write 2/5 with 10 equal parts.
- FR : Pour comparer 2/5 et 3/10, écris d'abord 2/5 avec 10 parts égales.
- ES : Para comparar 2/5 y 3/10, escribe primero 2/5 con 10 partes iguales.
- Réponse attendue : **4/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_compare_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : To compare 1/3 and 5/12, first write 1/3 with 12 equal parts.
- FR : Pour comparer 1/3 et 5/12, écris d'abord 1/3 avec 12 parts égales.
- ES : Para comparar 1/3 y 5/12, escribe primero 1/3 con 12 partes iguales.
- Réponse attendue : **4/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

