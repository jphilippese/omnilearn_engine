# Fiche de relecture — 102 · `ar_money` — Argent et prix unitaires

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 7 (brouillons : 7, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche HIGH_15_18
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ar_money
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ar_money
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ar_money --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ar_money --consent
```

## Contenu à relire

### 102 · `ar_money` — Argent et prix unitaires

- EN : Money and unit prices · ES : Dinero y precios unitarios
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : To compare offers, find the price of one unit: divide the price by the quantity. Line up the decimal points when you add or subtract money.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The price per ounce is the "speed" of spending.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A 12-ounce bag costs $3.60 and a 20-ounce bag costs $5.40. Which bag is cheaper per ounce?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `3.60 \div 12 = 0.30`
  - EN : Small bag: divide the price by 12.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `5.40 \div 20 = 0.27`
  - EN : Large bag: divide the price by 20.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `0.27 < 0.30`
  - EN : 0.27 is less than 0.30: the large bag is cheaper per ounce.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`3.60 < 5.40`~~
  - EN : Choosing the bag with the lower total price.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `0.30 > 0.27`
  - EN : Compare the price of one ounce, not the price of the whole bag.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `ar_money_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : Notebooks cost $2.35 each. What do 6 notebooks cost?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **141/10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_money_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : You pay for a $13.65 lunch with a $20 bill. How much change do you get?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **127/20**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_money_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Brand A sells 3 pounds of rice for $4.50. Brand B sells 5 pounds for $6.50. What is the lower price per pound?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **13/10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_money_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A pack of 8 pens costs $6.00. What is the price of one pen?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_money_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Gas costs $3.40 a gallon. How much do 12 gallons cost?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **204/5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_11` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Apples cost $1.20 a pound. How much do 3.5 pounds cost?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **21/5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_11` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A 6-pack of water costs $4.14. What is the price per bottle?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **69/100**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

