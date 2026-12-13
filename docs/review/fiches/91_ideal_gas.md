# Fiche de relecture — 91 · `ideal_gas` — Loi des gaz parfaits (PV = nRT)

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- **Chimie (TP.4)** : servie en release seulement après la relecture d'un enseignant de sciences (étape 2). L'étape 1 seule ne suffit pas.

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ideal_gas
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ideal_gas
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ideal_gas --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ideal_gas --consent
```

## Contenu à relire

### 91 · `ideal_gas` — Loi des gaz parfaits (PV = nRT)

- EN : Ideal gas law (PV = nRT) · ES : Ley de los gases ideales (PV = nRT)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : PV = nRT links pressure, volume, amount of gas and temperature in kelvin. Isolate the unknown as in any equation.
  - FR : PV = nRT relie la pression, le volume, la quantité de gaz et la température en kelvins. On isole l'inconnue comme dans toute équation.
  - ES : PV = nRT relaciona presión, volumen, cantidad de gas y temperatura en kelvin. Se despeja la incógnita como en cualquier ecuación.
- Analogie
  - EN : A bicycle pump: squeeze the volume and the pressure goes up.
  - FR : Une pompe à vélo : on réduit le volume et la pression monte.
  - ES : Una bomba de bicicleta: reduces el volumen y la presión sube.
- Exemple
  - EN : Find T when P = 100 kPa, V = 24.9 L and n = 1.00 mol (R = 8.31 L·kPa/(mol·K)).
  - FR : Trouve T quand P = 100 kPa, V = 24,9 L et n = 1,00 mol (R = 8,31 L·kPa/(mol·K)).
  - ES : Halla T cuando P = 100 kPa, V = 24,9 L y n = 1,00 mol (R = 8,31 L·kPa/(mol·K)).
- Étape 1 : `T = \frac{PV}{nR}`
  - EN : Isolate T: divide both sides by n times R.
  - FR : Isole T : divise les deux membres par n fois R.
  - ES : Despeja T: divide los dos miembros entre n por R.
- Étape 2 : `T = \frac{100 \times 24.9}{1.00 \times 8.31}`
  - EN : Replace the values.
  - FR : Remplace par les valeurs.
  - ES : Sustituye los valores.
- Étape 3 : `T \approx 300\text{ K}`
  - EN : T is about 300 K, which is about 27 °C.
  - FR : T vaut environ 300 K, soit environ 27 °C.
  - ES : T vale unos 300 K, es decir, unos 27 °C.
- Piège : ~~`T = 27`~~
  - EN : Using degrees Celsius for the temperature.
  - FR : Utiliser des degrés Celsius pour la température.
  - ES : Usar grados Celsius para la temperatura.
- Correction : `T = 27 + 273 = 300\text{ K}`
  - EN : In PV = nRT the temperature is always in kelvin: add 273 to the Celsius value.
  - FR : Dans PV = nRT, la température est toujours en kelvins : ajoute 273 à la valeur en Celsius.
  - ES : En PV = nRT la temperatura siempre va en kelvin: suma 273 al valor en Celsius.
- [ ] Leçon approuvée

#### `ideal_gas_pre` · PRE_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate n in P = (n × R × T) / V.
- FR : Isole n dans P = (n × R × T) / V.
- ES : Despeja n en P = (n × R × T) / V.
- Réponse attendue : **n = P × V / (R × T)**
- Démarche : P = n × R × T / V → n = P × V / (R × T)
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ideal_gas_001` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate T in P = (n × R × T) / V.
- FR : Isole T dans P = (n × R × T) / V.
- ES : Despeja T en P = (n × R × T) / V.
- Réponse attendue : **T = P × V / (n × R)**
- Démarche : P = n × R × T / V → T = P × V / (n × R)
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ideal_gas_002` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate V in P = (n × R × T) / V.
- FR : Isole V dans P = (n × R × T) / V.
- ES : Despeja V en P = (n × R × T) / V.
- Réponse attendue : **V = n × R × T / P**
- Démarche : P = n × R × T / V → V = n × R × T / P
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ideal_gas_post` · POST_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate n in V = (n × R × T) / P.
- FR : Isole n dans V = (n × R × T) / P.
- ES : Despeja n en V = (n × R × T) / P.
- Réponse attendue : **n = P × V / (R × T)**
- Démarche : V = n × R × T / P → n = P × V / (R × T)
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ideal_gas_j7` · J_PLUS_7 · FORMULA_REBUILDER · brouillon

- EN : Build the ideal gas law for the pressure P.
- FR : Construis la loi des gaz parfaits pour la pression P.
- ES : Construye la ley de los gases ideales para la presión P.
- Réponse attendue : **P = n × R × T / V**
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

