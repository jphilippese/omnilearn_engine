# Fiche de relecture — 92 · `sat_linear` — SAT : équations linéaires en contexte

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_linear
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_linear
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_linear --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_linear --consent
```

## Contenu à relire

### 92 · `sat_linear` — SAT : équations linéaires en contexte

- EN : SAT: linear equations in context · ES : SAT: ecuaciones lineales en contexto
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : In context, a linear equation often reads 'starting amount + rate × quantity = total'. Find each part in the text.
  - FR : En contexte, une équation linéaire se lit souvent « montant de départ + taux × quantité = total ». Repère chaque partie dans le texte.
  - ES : En contexto, una ecuación lineal suele leerse «cantidad inicial + tasa × cantidad = total». Busca cada parte en el texto.
- Analogie
  - EN : A phone plan: a fixed monthly fee plus a price for each gigabyte.
  - FR : Un forfait téléphonique : un prix fixe par mois plus un prix pour chaque gigaoctet.
  - ES : Una tarifa de móvil: una cuota fija al mes más un precio por cada gigabyte.
- Exemple
  - EN : A plumber charges 40 $ for the visit plus 35 $ per hour. The bill is 180 $. How many hours h did the plumber work?
  - FR : Un plombier facture 40 $ le déplacement plus 35 $ de l'heure. La facture est de 180 $. Combien d'heures h a-t-il travaillé ?
  - ES : Un fontanero cobra 40 $ por la visita más 35 $ por hora. La factura es de 180 $. ¿Cuántas horas h trabajó?
- Étape 1 : `35h + 40 = 180`
  - EN : Fixed part 40, rate 35 per hour, total 180.
  - FR : Partie fixe 40, taux 35 par heure, total 180.
  - ES : Parte fija 40, tasa 35 por hora, total 180.
- Étape 2 : `35h = 140`
  - EN : Subtract 40 from both sides.
  - FR : Soustrais 40 des deux côtés.
  - ES : Resta 40 en los dos lados.
- Étape 3 : `h = 4`
  - EN : Divide by 35: h = 4 hours.
  - FR : Divise par 35 : h = 4 heures.
  - ES : Divide entre 35: h = 4 horas.
- Piège : ~~`h = 180 \div 35 \approx 5.1`~~
  - EN : Dividing the total by the rate without removing the fixed fee.
  - FR : Diviser le total par le taux sans retirer la partie fixe.
  - ES : Dividir el total entre la tasa sin quitar la parte fija.
- Correction : `h = (180 - 40) \div 35 = 4`
  - EN : Remove the one-off amount first, then divide by the rate.
  - FR : Retire d'abord le montant fixe, puis divise par le taux.
  - ES : Quita primero la cantidad fija y luego divide entre la tasa.
- [ ] Leçon approuvée

#### `sat_linear_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve 7x + 4 = 46.
- FR : Résous 7x + 4 = 46.
- ES : Resuelve 7x + 4 = 46.
- Réponse attendue : **x = 6**
  - Étape s1 : − 4 → 42
  - Étape s2 : ÷ 7 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_linear_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A gym charges a 25 $ fee plus 15 $ per month. Sam paid 160 $ in total. Find the number of months m. Solve 15m + 25 = 160.
- FR : Une salle de sport facture 25 $ d'inscription plus 15 $ par mois. Sam a payé 160 $ au total. Trouve le nombre de mois m. Résous 15m + 25 = 160.
- ES : Un gimnasio cobra 25 $ de inscripción más 15 $ al mes. Sam pagó 160 $ en total. Halla el número de meses m. Resuelve 15m + 25 = 160.
- Réponse attendue : **m = 9**
  - Étape s1 : − 25 → 135
  - Étape s2 : ÷ 15 → 9
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_linear_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 0.5x − 3 = 4.
- FR : Résous 0,5x − 3 = 4.
- ES : Resuelve 0,5x − 3 = 4.
- Réponse attendue : **x = 14**
  - Étape s1 : + 3 → 7
  - Étape s2 : ÷ 0.5 → 14
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_linear_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A plumber charges 12 $ plus 3.50 $ per hour of travel; the bill is 47 $. Find h. Solve 3.5h + 12 = 47.
- FR : Un plombier facture 12 $ plus 3,50 $ par heure de trajet ; la facture est de 47 $. Trouve h. Résous 3,5h + 12 = 47.
- ES : Un fontanero cobra 12 $ más 3,50 $ por hora de viaje; la factura es de 47 $. Halla h. Resuelve 3,5h + 12 = 47.
- Réponse attendue : **h = 10**
  - Étape s1 : − 12 → 35
  - Étape s2 : ÷ 3.5 → 10
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_linear_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve 9x − 15 = 30.
- FR : Résous 9x − 15 = 30.
- ES : Resuelve 9x − 15 = 30.
- Réponse attendue : **x = 5**
  - Étape s1 : + 15 → 45
  - Étape s2 : ÷ 9 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

