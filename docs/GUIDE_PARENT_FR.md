# OmniLearn — Guide parent (pilote Famille et Église, version 0.4.0)

OmniLearn fonctionne **entièrement sur l'appareil** : pas de compte, pas d'Internet, aucune donnée envoyée. L'application n'a même pas la permission d'accéder au réseau.

> **Version pilote :** contenu vérifié par l'équipe, relecture par des enseignants en cours. Signalez-nous toute erreur.
>
> Concrètement : chaque exercice, micro-leçon et définition du glossaire montré par l'application a été relu par l'équipe. La relecture par des enseignants est en cours ; tant qu'elle n'est pas faite, l'application ne présente jamais un contenu comme validé par des enseignants. Si vous ou votre enfant repérez une erreur, dites-le-nous.

## 1. Installer l'application (par fichier)

> **Rappel :** le pilote s'installe **uniquement par fichier APK, sur Android**. L'application n'est ni sur le Play Store ni sur l'App Store, et n'existe pas pour iPhone ou iPad. N'installez qu'un fichier remis par l'organisateur du pilote.

1. Récupérez le fichier `app-arm64-v8a-release.apk` (téléphones récents) auprès de l'organisateur du pilote, par câble USB ou carte mémoire. Pour un ancien téléphone 32 bits, utilisez `app-armeabi-v7a-release.apk`.
2. Sur le téléphone, ouvrez le fichier. Android demande d'**autoriser l'installation depuis cette source** (le gestionnaire de fichiers) : acceptez pour cette fois seulement.
3. Installez, puis désactivez à nouveau l'autorisation dans *Paramètres › Applications › Accès spécial › Installer des applis inconnues*.
4. Pour une mise à jour, installez le nouveau fichier par-dessus : les profils et la progression sont conservés.

Android 7.0 ou plus récent ; environ 25 Mo d'espace.

## 1 bis. Premier lancement : choisir le mode d'utilisation
Au tout premier lancement, l'application demande comment l'appareil sera utilisé :

| Mode | Pour qui | Code PIN |
|---|---|---|
| **Mode Famille** | Un parent et les profils de ses enfants. | Obligatoire, créé tout de suite. |
| **Apprenant autonome (13+ / université)** | Un ado ou un adulte qui apprend seul sur son appareil : prénom, avatar, tranche (13–14 ans, 15–18 ans ou Université/Adulte) et langue, puis accès direct au parcours et aux micro-leçons. | Facultatif, ajoutable plus tard. |
| **Tuteur / Salle de classe** | Un tuteur ou mentor (15–18 ans ou adulte) qui suit plusieurs apprentis. | Facultatif, ajoutable plus tard. |

Hors Mode Famille, l'« Espace parent » s'appelle **Réglages** : tant qu'aucun PIN n'est créé, il s'ouvre sans code (carte *Protéger par un code PIN*). Le mode peut être changé dans les Réglages ; passer en Mode Famille impose de créer un PIN. Une installation existante reste en Mode Famille après la mise à jour.

## 2. Code PIN parent
- En Mode Famille, le code PIN à 4 chiffres est créé au premier lancement (saisi deux fois). Dans les autres modes, il s'ajoute depuis les Réglages.
- Le PIN protège l'espace parent : création et suppression des profils, langue, limites de temps, suivi de progression et sauvegardes.
- Le PIN n'est jamais stocké en clair. **Il n'existe pas de récupération** : notez-le en lieu sûr. Il est aussi nécessaire pour restaurer une sauvegarde.

## 3. Profils des enfants
Dans l'espace parent, **Ajouter un profil** : prénom, avatar, tranche d'âge, langue d'apprentissage, séparateur décimal (`3.14` ou `3,14`), centres d'intérêt, lecture à voix haute et limite quotidienne de temps.

| Tranche | Contenu |
|---|---|
| Éveil (3–5 ans) | Compter, comparer, trier, **avec un adulte**. Rien n'est enregistré ; arrêt automatique à 10 minutes. |
| Primaire (6–10 ans) | Fractions, fractions équivalentes, rapports simples. |
| Collège (11–14 ans) | Proportions, équations, pente, unités. |
| Lycée (15–18 ans) | Algèbre, analyse dimensionnelle, moles, stœchiométrie, SAT. Le rôle **Tuteur** permet de guider un plus jeune. |
| Université / Adulte | Tout le fil, du primaire au lycée (Apprenant autonome ou Tuteur). |

À la première ouverture, un court **test de positionnement** (facultatif) propose un point de départ. L'enfant choisit ensuite un concept sur « Mon parcours ». S'il ferme l'application, il **reprend exactement où il en était**.

Le **suivi** (icône graphique à côté de chaque profil) montre la maîtrise par concept, les erreurs fréquentes et le temps passé.

**Retours du pilote :** à la fin de chaque exercice et de chaque micro-leçon, l'enfant peut appuyer sur « J'ai compris », « Je n'ai pas compris » ou « Je crois qu'il y a une erreur ». Aucun texte à taper pour les enfants ; les profils adultes et tuteurs peuvent ajouter un court commentaire. Rien n'est demandé aux profils Éveil. *Espace parent › Sauvegarde › Exporter le résumé des retours* crée un fichier `.md` **anonyme** (sans prénom) dans le dossier des sauvegardes, à nous transmettre.

## 4. Sauvegarde et transfert
- *Espace parent › Sauvegarde › Exporter une sauvegarde* crée un fichier `.omni` **chiffré avec votre PIN**.
- Le fichier se trouve dans le dossier indiqué à l'écran (`Android/data/com.omnilearn.omnilearn_engine/files/backups`). Copiez-le sur un ordinateur par câble USB.
- Pour restaurer (nouvel appareil, réinstallation) : copiez le fichier dans ce même dossier, puis *Restaurer* et saisissez le PIN **de la sauvegarde**. La restauration remplace tous les profils de l'appareil.
- Désinstaller l'application efface ses données : exportez d'abord une sauvegarde.
- L'export demande un PIN : hors Mode Famille, créez-le d'abord dans les Réglages.

## 4 bis. Club Famille
Sur l'écran d'accueil partagé :
- **Défi de la semaine** : un objectif commun d'activités réussies, du lundi au dimanche, avec une seule barre de progression pour toute la famille. Les enfants ne sont jamais comparés. Vous réglez l'objectif dans l'espace parent (*Défi familial hebdomadaire*).
- **Mur des exploits** : concepts maîtrisés, tests réussis, séries de jours d'affilée, défi atteint.
- **Kudos** : un enfant envoie à un autre un encouragement **choisi dans une liste** (« Bravo ! », « Tu vas y arriver ! »…). Il n'y a aucun message libre. Le destinataire le voit sur son accueil.
- **Série** (🔥) : nombre de jours d'affilée avec au moins une activité.

Ces informations restent sur l'appareil, dans la base chiffrée, et sont incluses dans les sauvegardes. Les profils Éveil n'y participent pas.

## 4 ter. « Ma Classe » (profils Tuteur)
L'accueil d'un profil **Tuteur** commence par **Ma Classe** :
- une carte par apprenti lié (jamais les profils Éveil) : tranche d'âge et concept en cours, maîtrise globale, série, dernière séance et les 2 erreurs types les plus fréquentes ;
- **Attribuer** : 1 à 3 concepts « À travailler », épinglés en tête de « Mon parcours » chez l'apprenti et cochés à 80 % de maîtrise ; **À travailler : toute la classe** les donne à tous (chacun ne reçoit que les concepts de son propre parcours) ;
- **Objectif de classe** : activités réussies ensemble dans la semaine, réglé par pas de 5, sans classement ;
- **Kudos** : encouragements choisis dans la liste, jamais de texte libre ;
- **Guider** : séance accompagnée, comme avant.

En Mode Famille, c'est le parent qui lie les apprentis au tuteur (dans le profil du tuteur). En Mode Classe, le tuteur ajoute lui-même ses apprentis (**Ajouter un apprenti**) ; si un PIN existe, il est demandé pour ouvrir le profil du tuteur.

### Suivre un élève à distance (`.omniprogress`)
1. Sur l'appareil de l'élève : **Partager ma progression** (accueil), puis choisir un **code de partage à 4 chiffres** (saisi deux fois). Un fichier `progres-<prénom>-<date>.omniprogress` est créé dans le dossier affiché (`…/files/progress`).
2. L'élève transmet le fichier (câble USB, carte mémoire…) et **donne le code de vive voix**, jamais avec le fichier.
3. Sur l'appareil du tuteur : *Ma Classe › Importer un fichier .omniprogress*, copier le fichier dans le dossier affiché, le toucher et saisir le code. L'élève apparaît dans **Suivi à distance** ; un résumé plus récent remplace le précédent, un plus ancien est ignoré.

Le résumé contient uniquement le prénom, l'avatar, la tranche d'âge, la maîtrise par concept, les devoirs terminés, la série, la date de la dernière séance et les erreurs fréquentes. Il ne contient ni réponses, ni historique détaillé, ni centres d'intérêt, ni PIN. Il est chiffré (AES-256) avec le code de partage : un code à 4 chiffres ralentit une personne qui aurait le fichier sans l'arrêter, gardez le fichier entre l'élève et son tuteur.

## 5. Confidentialité
- Aucune connexion Internet, aucun compte, aucune publicité, aucune mesure d'audience.
- La base de données est chiffrée (AES-256) avec une clé gardée dans le coffre sécurisé du téléphone.
- Les profils Éveil n'enregistrent aucune donnée.
- La lecture à voix haute utilise la voix installée sur le téléphone, sans réseau.

## 6. En cas de problème
- « Code PIN incorrect ou fichier endommagé » : vérifiez le PIN utilisé **au moment de la sauvegarde**.
- « Code incorrect ou fichier abîmé » à l'import d'un `.omniprogress` : redemandez le code de partage à l'élève, ou un nouveau fichier.
- Plus d'activité aujourd'hui : la limite quotidienne est atteinte ; modifiez-la dans le profil.
- Signalez tout contenu erroné à l'organisateur du pilote avec le nom du concept affiché.
