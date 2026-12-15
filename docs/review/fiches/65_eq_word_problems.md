# Fiche de relecture — 65 · `eq_word_problems` — Mettre un problème en équation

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_word_problems
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_word_problems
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_word_problems --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_word_problems --consent
```

## Contenu à relire

### 65 · `eq_word_problems` — Mettre un problème en équation

- EN : Writing and solving equations from a story · ES : Plantear y resolver ecuaciones a partir de un problema
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : To turn a problem into an equation: name the unknown with a letter, translate each sentence, then solve.
  - FR : Pour mettre un problème en équation : nomme l'inconnue par une lettre, traduis chaque phrase, puis résous.
  - ES : Para plantear un problema como ecuación: nombra la incógnita con una letra, traduce cada frase y resuelve.
- Analogie
  - EN : Like translating from one language to another: '8 € per ticket' becomes 8n.
  - FR : Comme traduire d'une langue à une autre : « 8 € par billet » devient 8n.
  - ES : Como traducir de un idioma a otro: «8 € por entrada» se convierte en 8n.
- Exemple
  - EN : A cinema charges 8 € per ticket plus a 5 € booking fee. A group pays 61 €. How many tickets n?
  - FR : Un cinéma facture 8 € par billet plus 5 € de frais de réservation. Un groupe paie 61 €. Combien de billets n ?
  - ES : Un cine cobra 8 € por entrada más 5 € de gastos de reserva. Un grupo paga 61 €. ¿Cuántas entradas n?
- Étape 1
  - EN : The unknown: n, the number of tickets.
  - FR : L'inconnue : n, le nombre de billets.
  - ES : La incógnita: n, el número de entradas.
- Étape 2 : `8n + 5 = 61`
  - EN : Translate: 8 € per ticket gives 8n, plus 5 € once, for a total of 61.
  - FR : Traduis : 8 € par billet donne 8n, plus 5 € une fois, pour un total de 61.
  - ES : Traduce: 8 € por entrada da 8n, más 5 € una vez, para un total de 61.
- Étape 3 : `8n = 56 \;\Rightarrow\; n = 7`
  - EN : Solve: 8n = 56, so n = 7.
  - FR : Résous : 8n = 56, donc n = 7.
  - ES : Resuelve: 8n = 56, así que n = 7.
- Étape 4
  - EN : Answer with a sentence: the group bought 7 tickets.
  - FR : Réponds par une phrase : le groupe a acheté 7 billets.
  - ES : Responde con una frase: el grupo compró 7 entradas.
- Piège : ~~`13n = 61`~~
  - EN : Attaching the fixed fee to the unknown: (8 + 5)n.
  - FR : Accrocher les frais fixes à l'inconnue : (8 + 5)n.
  - ES : Unir los gastos fijos a la incógnita: (8 + 5)n.
- Correction : `8n + 5 = 61`
  - EN : Only the amount that repeats goes with n; the fixed fee is added once.
  - FR : Seule la quantité qui se répète va avec n ; les frais fixes s'ajoutent une seule fois.
  - ES : Solo la cantidad que se repite va con n; los gastos fijos se suman una vez.
- [ ] Leçon approuvée

#### `eq_word_problems_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Concert tickets cost 7 € each plus a 5 € booking fee. The total is 47 €. With t the number of tickets: Solve 7t + 5 = 47.
- FR : Des places de concert coûtent 7 € chacune, plus 5 € de frais. Le total est de 47 €. Avec t le nombre de places : Résous 7t + 5 = 47.
- ES : Las entradas cuestan 7 € cada una más 5 € de gastos. El total es 47 €. Con t el número de entradas: Resuelve 7t + 5 = 47.
- Réponse attendue : **t = 6**
  - Étape s1 : − 5 → 42
  - Étape s2 : ÷ 7 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_word_problems_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A phone plan costs 15 € per month plus 30 € to start. We paid 120 €. With m the number of months: Solve 15m + 30 = 120.
- FR : Un forfait coûte 15 € par mois plus 30 € à l'ouverture. On a payé 120 €. Avec m le nombre de mois : Résous 15m + 30 = 120.
- ES : Una tarifa cuesta 15 € al mes más 30 € de alta. Pagamos 120 €. Con m el número de meses: Resuelve 15m + 30 = 120.
- Réponse attendue : **m = 6**
  - Étape s1 : − 30 → 90
  - Étape s2 : ÷ 15 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_word_problems_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A taxi charges 4 € plus 2 € per km. The ride costs 22 €. With k the distance in km: Solve 2k + 4 = 22.
- FR : Un taxi facture 4 € plus 2 € par km. La course coûte 22 €. Avec k la distance en km : Résous 2k + 4 = 22.
- ES : Un taxi cobra 4 € más 2 € por km. El viaje cuesta 22 €. Con k la distancia en km: Resuelve 2k + 4 = 22.
- Réponse attendue : **k = 9**
  - Étape s1 : − 4 → 18
  - Étape s2 : ÷ 2 → 9
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_word_problems_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A pool charges 20 € a year plus 12 € per visit. Mia paid 92 €. With v the number of visits: Solve 12v + 20 = 92.
- FR : Une piscine coûte 20 € par an plus 12 € par entrée. Mia a payé 92 €. Avec v le nombre d'entrées : Résous 12v + 20 = 92.
- ES : Una piscina cuesta 20 € al año más 12 € por entrada. Mía pagó 92 €. Con v el número de entradas: Resuelve 12v + 20 = 92.
- Réponse attendue : **v = 6**
  - Étape s1 : − 20 → 72
  - Étape s2 : ÷ 12 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_word_problems_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Notebooks cost 3 € each and a bag costs 6 €. Sam spends 27 €. With c the number of notebooks: Solve 3c + 6 = 27.
- FR : Des cahiers coûtent 3 € chacun et un sac 6 €. Sam dépense 27 €. Avec c le nombre de cahiers : Résous 3c + 6 = 27.
- ES : Los cuadernos cuestan 3 € cada uno y una bolsa 6 €. Sam gasta 27 €. Con c el número de cuadernos: Resuelve 3c + 6 = 27.
- Réponse attendue : **c = 7**
  - Étape s1 : − 6 → 21
  - Étape s2 : ÷ 3 → 7
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_ar_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A phone plan costs $25 a month plus $0.10 per text. One month’s bill is $38. How many texts were sent?
- FR : Un forfait coûte 25 $ par mois plus 0,10 $ par SMS. La facture d’un mois est de 38 $. Combien de SMS ont été envoyés ?
- ES : — (repli anglais)
- Réponse attendue : **130**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Sam is 4 years older than twice Lee’s age. Sam is 30. How old is Lee?
- FR : Sam a 4 ans de plus que le double de l’âge de Lee. Sam a 30 ans. Quel âge a Lee ?
- ES : — (repli anglais)
- Réponse attendue : **13**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

