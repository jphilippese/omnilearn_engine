# Fiche de relecture — 78 · `powers_of_ten` — Très grands et très petits nombres (puissances de 10)

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept powers_of_ten
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept powers_of_ten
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept powers_of_ten --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept powers_of_ten --consent
```

## Contenu à relire

### 78 · `powers_of_ten` — Très grands et très petits nombres (puissances de 10)

- EN : Very large and very small numbers (powers of 10) · ES : Números muy grandes y muy pequeños (potencias de 10)
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : Very big or very small numbers use powers of 10: 3 600 000 = 3.6 × 10⁶. Converting often means multiplying or dividing by a power of 10.
  - FR : Les très grands ou très petits nombres s'écrivent avec des puissances de 10 : 3 600 000 = 3,6 × 10⁶. Convertir revient souvent à multiplier ou diviser par une puissance de 10.
  - ES : Los números muy grandes o muy pequeños se escriben con potencias de 10: 3 600 000 = 3,6 × 10⁶. Convertir suele ser multiplicar o dividir por una potencia de 10.
- Analogie
  - EN : Each power of 10 moves the decimal point one place, like a lift going up or down one floor.
  - FR : Chaque puissance de 10 déplace la virgule d'un rang, comme un ascenseur qui monte ou descend d'un étage.
  - ES : Cada potencia de 10 mueve la coma un lugar, como un ascensor que sube o baja un piso.
- Exemple
  - EN : A runner trains for 7 200 000 ms in a week. How many hours is that?
  - FR : Une coureuse s'entraîne 7 200 000 ms dans la semaine. Combien d'heures cela fait-il ?
  - ES : Una corredora entrena 7 200 000 ms en una semana. ¿Cuántas horas son?
- Étape 1 : `7\,200\,000\text{ ms} \times \frac{1\text{ s}}{10^3\text{ ms}} = 7200\text{ s}`
  - EN : Milliseconds to seconds: divide by 1000, which is 10 to the power 3.
  - FR : Des millisecondes aux secondes : divise par 1000, c'est-à-dire 10 puissance 3.
  - ES : De milisegundos a segundos: divide entre 1000, es decir, 10 elevado a 3.
- Étape 2 : `7200\text{ s} \times \frac{1\text{ h}}{3600\text{ s}}`
  - EN : Seconds to hours: divide by 3600.
  - FR : Des secondes aux heures : divise par 3600.
  - ES : De segundos a horas: divide entre 3600.
- Étape 3 : `= 2\text{ h}`
  - EN : That is 2 hours.
  - FR : Cela fait 2 heures.
  - ES : Son 2 horas.
- Piège : ~~`7\,200\,000 \div 10^3 = 72\,000`~~
  - EN : Losing count of the zeros when dividing by 1000.
  - FR : Perdre le compte des zéros en divisant par 1000.
  - ES : Perder la cuenta de los ceros al dividir entre 1000.
- Correction : `7\,200\,000 \div 10^3 = 7200`
  - EN : Dividing by 10³ moves the decimal point 3 places to the left: count them.
  - FR : Diviser par 10³ déplace la virgule de 3 rangs vers la gauche : compte-les.
  - ES : Dividir entre 10³ mueve la coma 3 lugares a la izquierda: cuéntalos.
- [ ] Leçon approuvée

#### `powers_of_ten_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Write 0.0045 km in millimetres (×10³, then ×10³ again).
- FR : Écris 0,0045 km en millimètres (×10³, puis encore ×10³).
- ES : Escribe 0,0045 km en milímetros (×10³ y otra vez ×10³).
- Réponse attendue : **4500 mm**
- Démarche : 0.0045 km × (1000 m / 1 km) × (1000 mm / 1 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `powers_of_ten_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A machine has run for 3600000 s. How many hours is that?
- FR : Une machine a fonctionné 3600000 s. Combien d'heures cela fait-il ?
- ES : Una máquina ha funcionado 3600000 s. ¿Cuántas horas son?
- Réponse attendue : **1000 h**
- Démarche : 3600000 s × (1 min / 60 s) × (1 h / 60 min)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `powers_of_ten_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A sack contains 2500000 mg of rice. How many kilograms is that?
- FR : Un sac contient 2500000 mg de riz. Combien de kilogrammes cela fait-il ?
- ES : Un saco contiene 2500000 mg de arroz. ¿Cuántos kilogramos son?
- Réponse attendue : **2.5 kg**
- Démarche : 2500000 mg × (1 g / 1000 mg) × (1 kg / 1000 g)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `powers_of_ten_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Write 0.00072 km in centimetres.
- FR : Écris 0,00072 km en centimètres.
- ES : Escribe 0,00072 km en centímetros.
- Réponse attendue : **72 cm**
- Démarche : 0.00072 km × (1000 m / 1 km) × (100 cm / 1 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `powers_of_ten_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Write 0.035 kg in milligrams.
- FR : Écris 0,035 kg en milligrammes.
- ES : Escribe 0,035 kg en miligramos.
- Réponse attendue : **35000 mg**
- Démarche : 0.035 kg × (1000 g / 1 kg) × (1000 mg / 1 g)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

