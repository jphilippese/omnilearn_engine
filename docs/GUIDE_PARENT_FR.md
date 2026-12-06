# OmniLearn — Guide parent (pilote Famille et Église, version 0.4.0)

OmniLearn fonctionne **entièrement sur l'appareil** : pas de compte, pas d'Internet, aucune donnée envoyée. L'application n'a même pas la permission d'accéder au réseau.

## 1. Installer l'application (par fichier)
1. Récupérez le fichier `app-arm64-v8a-release.apk` (téléphones récents) auprès de l'organisateur du pilote, par câble USB ou carte mémoire. Pour un ancien téléphone 32 bits, utilisez `app-armeabi-v7a-release.apk`.
2. Sur le téléphone, ouvrez le fichier. Android demande d'**autoriser l'installation depuis cette source** (le gestionnaire de fichiers) : acceptez pour cette fois seulement.
3. Installez, puis désactivez à nouveau l'autorisation dans *Paramètres › Applications › Accès spécial › Installer des applis inconnues*.
4. Pour une mise à jour, installez le nouveau fichier par-dessus : les profils et la progression sont conservés.

Android 7.0 ou plus récent ; environ 25 Mo d'espace.

## 2. Code PIN parent
- Au premier lancement, touchez **Espace parent** et choisissez un code PIN à 4 chiffres (saisi deux fois).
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

À la première ouverture, un court **test de positionnement** (facultatif) propose un point de départ. L'enfant choisit ensuite un concept sur « Mon parcours ». S'il ferme l'application, il **reprend exactement où il en était**.

Le **suivi** (icône graphique à côté de chaque profil) montre la maîtrise par concept, les erreurs fréquentes et le temps passé.

## 4. Sauvegarde et transfert
- *Espace parent › Sauvegarde › Exporter une sauvegarde* crée un fichier `.omni` **chiffré avec votre PIN**.
- Le fichier se trouve dans le dossier indiqué à l'écran (`Android/data/com.omnilearn.omnilearn_engine/files/backups`). Copiez-le sur un ordinateur par câble USB.
- Pour restaurer (nouvel appareil, réinstallation) : copiez le fichier dans ce même dossier, puis *Restaurer* et saisissez le PIN **de la sauvegarde**. La restauration remplace tous les profils de l'appareil.
- Désinstaller l'application efface ses données : exportez d'abord une sauvegarde.

## 4 bis. Club Famille
Sur l'écran d'accueil partagé :
- **Défi de la semaine** : un objectif commun d'activités réussies, du lundi au dimanche, avec une seule barre de progression pour toute la famille. Les enfants ne sont jamais comparés. Vous réglez l'objectif dans l'espace parent (*Défi familial hebdomadaire*).
- **Mur des exploits** : concepts maîtrisés, tests réussis, séries de jours d'affilée, défi atteint.
- **Kudos** : un enfant envoie à un autre un encouragement **choisi dans une liste** (« Bravo ! », « Tu vas y arriver ! »…). Il n'y a aucun message libre. Le destinataire le voit sur son accueil.
- **Série** (🔥) : nombre de jours d'affilée avec au moins une activité.

Ces informations restent sur l'appareil, dans la base chiffrée, et sont incluses dans les sauvegardes. Les profils Éveil n'y participent pas.

## 5. Confidentialité
- Aucune connexion Internet, aucun compte, aucune publicité, aucune mesure d'audience.
- La base de données est chiffrée (AES-256) avec une clé gardée dans le coffre sécurisé du téléphone.
- Les profils Éveil n'enregistrent aucune donnée.
- La lecture à voix haute utilise la voix installée sur le téléphone, sans réseau.

## 6. En cas de problème
- « Code PIN incorrect ou fichier endommagé » : vérifiez le PIN utilisé **au moment de la sauvegarde**.
- Plus d'activité aujourd'hui : la limite quotidienne est atteinte ; modifiez-la dans le profil.
- Signalez tout contenu erroné à l'organisateur du pilote avec le nom du concept affiché.
