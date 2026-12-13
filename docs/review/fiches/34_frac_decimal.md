# Fiche de relecture — 34 · `frac_decimal` — Fractions et nombres décimaux (dixièmes)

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_decimal
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_decimal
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_decimal --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_decimal --consent
```

## Contenu à relire

### 34 · `frac_decimal` — Fractions et nombres décimaux (dixièmes)

- EN : Fractions and decimals (tenths) · ES : Fracciones y decimales (décimas)
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : Tenths link fractions and decimals: 1/10 = 0.1. Write the fraction with 10 parts, then read it as a decimal.
  - FR : Les dixièmes relient fractions et nombres décimaux : 1/10 = 0,1. Écris la fraction avec 10 parts, puis lis-la comme un nombre décimal.
  - ES : Las décimas unen fracciones y decimales: 1/10 = 0,1. Escribe la fracción con 10 partes y léela como un número decimal.
- Analogie
  - EN : On a ruler, each centimetre is cut into 10 millimetres: 7 millimetres is 7/10 of a centimetre, or 0.7 cm.
  - FR : Sur une règle, chaque centimètre est coupé en 10 millimètres : 7 millimètres, c'est 7/10 de centimètre, soit 0,7 cm.
  - ES : En una regla, cada centímetro se divide en 10 milímetros: 7 milímetros son 7/10 de centímetro, o sea 0,7 cm.
- Exemple
  - EN : Write 1/2 as a decimal.
  - FR : Écris 1/2 sous forme de nombre décimal.
  - ES : Escribe 1/2 como número decimal.
- Étape 1 : `2 \times 5 = 10`
  - EN : To get 10 parts, multiply 2 by 5.
  - FR : Pour obtenir 10 parts, multiplie 2 par 5.
  - ES : Para obtener 10 partes, multiplica 2 por 5.
- Étape 2 : `\frac{1}{2} = \frac{1 \times 5}{2 \times 5} = \frac{5}{10}`
  - EN : Do the same to the top: 1/2 = 5/10.
  - FR : Fais pareil en haut : 1/2 = 5/10.
  - ES : Haz lo mismo arriba: 1/2 = 5/10.
- Étape 3 : `\frac{5}{10} = 0.5`
  - EN : 5 tenths is 0.5.
  - FR : 5 dixièmes, c'est 0,5.
  - ES : 5 décimas son 0,5.
- Piège : ~~`\frac{1}{2} = 1.2`~~
  - EN : Writing the digits of the fraction side by side: 1/2 is not 1.2.
  - FR : Écrire les chiffres de la fraction côte à côte : 1/2 n'est pas 1,2.
  - ES : Escribir las cifras de la fracción una al lado de otra: 1/2 no es 1,2.
- Correction : `\frac{1}{2} = \frac{5}{10} = 0.5`
  - EN : First write the fraction in tenths: the decimal shows the number of tenths.
  - FR : Écris d'abord la fraction en dixièmes : le nombre décimal montre le nombre de dixièmes.
  - ES : Escribe primero la fracción en décimas: el decimal muestra el número de décimas.
- [ ] Leçon approuvée

#### `frac_decimal_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Write 1/2 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 1/2 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 1/2 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **5/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_decimal_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Write 1/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 1/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 1/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **2/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_decimal_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Write 3/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 3/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 3/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **6/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_decimal_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Write 4/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 4/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 4/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **8/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_decimal_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Write 2/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 2/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 2/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **4/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

