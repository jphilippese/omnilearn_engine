# Fiche de relecture — 30 · `frac_add` — Additionner des fractions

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_add
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_add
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_add --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_add --consent
```

## Contenu à relire

### 30 · `frac_add` — Additionner des fractions

- EN : Adding fractions · ES : Sumar fracciones
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

- Idée clé
  - EN : To add fractions with different denominators, first cut them into parts of the same size, then add the tops.
  - FR : Pour additionner des fractions de dénominateurs différents, coupe-les d'abord en parts de même taille, puis additionne les nombres du haut.
  - ES : Para sumar fracciones con denominadores distintos, córtalas primero en partes del mismo tamaño y luego suma los de arriba.
- Analogie
  - EN : You cannot add 1 big slice and 1 small slice directly: cut the big one so that all the slices are the same size.
  - FR : On ne peut pas additionner directement 1 grande part et 1 petite : coupe la grande pour que toutes les parts aient la même taille.
  - ES : No puedes sumar directamente 1 trozo grande y 1 pequeño: corta el grande para que todos los trozos tengan el mismo tamaño.
- Exemple
  - EN : Add 1/2 + 1/8.
  - FR : Calcule 1/2 + 1/8.
  - ES : Calcula 1/2 + 1/8.
- Étape 1 : `2 \times 4 = 8`
  - EN : Common denominator: 8, because 2 × 4 = 8.
  - FR : Dénominateur commun : 8, car 2 × 4 = 8.
  - ES : Denominador común: 8, porque 2 × 4 = 8.
- Étape 2 : `\frac{1}{2} = \frac{1 \times 4}{2 \times 4} = \frac{4}{8}`
  - EN : Write 1/2 in eighths: 1/2 = 4/8.
  - FR : Écris 1/2 en huitièmes : 1/2 = 4/8.
  - ES : Escribe 1/2 en octavos: 1/2 = 4/8.
- Étape 3 : `\frac{4}{8} + \frac{1}{8} = \frac{5}{8}`
  - EN : Add the tops: 4/8 + 1/8 = 5/8.
  - FR : Additionne les nombres du haut : 4/8 + 1/8 = 5/8.
  - ES : Suma los de arriba: 4/8 + 1/8 = 5/8.
- Piège : ~~`\frac{1}{2} + \frac{1}{8} = \frac{2}{10}`~~
  - EN : Adding the tops together and the bottoms together.
  - FR : Additionner les nombres du haut entre eux et ceux du bas entre eux.
  - ES : Sumar los de arriba entre sí y los de abajo entre sí.
- Correction : `\frac{4}{8} + \frac{1}{8} = \frac{5}{8}`
  - EN : First the same denominator, then add only the tops.
  - FR : D'abord le même dénominateur, puis on additionne seulement les nombres du haut.
  - ES : Primero el mismo denominador y luego suma solo los de arriba.
- [ ] Leçon approuvée

#### `frac_add_place` · PLACEMENT · FRACTION_MODEL · brouillon

- EN : Add 1/4 + 1/8 on the model.
- FR : Additionne 1/4 + 1/8 sur le modèle.
- ES : Suma 1/4 + 1/8 en el modelo.
- Réponse attendue : **3/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Add 1/2 + 1/3 on the model.
- FR : Additionne 1/2 + 1/3 sur le modèle.
- ES : Suma 1/2 + 1/3 en el modelo.
- Réponse attendue : **5/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Léa eats 1/4 of a pie, then 1/2 of the same pie. How much did she eat?
- FR : Léa mange 1/4 d'une tarte, puis 1/2 de la même tarte. Quelle part a-t-elle mangée ?
- ES : Lea come 1/4 de una tarta y luego 1/2 de la misma tarta. ¿Cuánto comió?
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A ribbon: 1/3 is red and 1/6 is blue. Which fraction of the ribbon is colored?
- FR : Un ruban : 1/3 est rouge et 1/6 est bleu. Quelle fraction du ruban est colorée ?
- ES : Una cinta: 1/3 es roja y 1/6 es azul. ¿Qué fracción de la cinta está coloreada?
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Add 1/4 + 1/3 on the model.
- FR : Additionne 1/4 + 1/3 sur le modèle.
- ES : Suma 1/4 + 1/3 en el modelo.
- Réponse attendue : **7/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_add_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Add 1/2 + 1/6 on the model.
- FR : Additionne 1/2 + 1/6 sur le modèle.
- ES : Suma 1/2 + 1/6 en el modelo.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

