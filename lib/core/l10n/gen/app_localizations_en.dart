import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'OmniLearn';

  @override
  String get whoIsLearning => 'Who is learning today?';

  @override
  String get noProfilesYet => 'No profiles yet. Ask a parent to create one.';

  @override
  String get parentArea => 'Parent area';

  @override
  String get enterParentPin => 'Enter the parent PIN';

  @override
  String get createParentPin => 'Create a 4-digit parent PIN';

  @override
  String get confirmParentPin => 'Confirm the parent PIN';

  @override
  String get pinMismatch => 'The PINs do not match. Try again.';

  @override
  String get wrongPin => 'Wrong PIN';

  @override
  String tooManyAttempts(int seconds) {
    return 'Too many attempts. Wait $seconds s.';
  }

  @override
  String get deleteDigit => 'Delete digit';

  @override
  String get profiles => 'Profiles';

  @override
  String get addProfile => 'Add a profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get deleteProfile => 'Delete profile';

  @override
  String deleteProfileConfirm(String name) {
    return 'Delete $name\'s profile and all their progress?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get displayNameLabel => 'First name or nickname';

  @override
  String get displayNameHelper => 'No surname, no e-mail.';

  @override
  String get displayNameRequired =>
      'Please enter a first name or nickname (max 30 characters).';

  @override
  String get avatar => 'Avatar';

  @override
  String get ageBand => 'Age group';

  @override
  String get ageEarly => 'Early years (3–5)';

  @override
  String get agePrimary => 'Primary (6–10)';

  @override
  String get ageMiddle => 'Middle school (11–14)';

  @override
  String get ageHigh => 'High school (15–18)';

  @override
  String get role => 'Role';

  @override
  String get roleLearner => 'Learner';

  @override
  String get roleTutor => 'Tutor';

  @override
  String get roleEarly => 'Guided activities';

  @override
  String get tutoredProfiles => 'Profiles this tutor can guide';

  @override
  String get interests => 'Interests (up to 3)';

  @override
  String get interestSpace => 'Space';

  @override
  String get interestAnimals => 'Animals';

  @override
  String get interestSport => 'Sport';

  @override
  String get interestMusic => 'Music';

  @override
  String get interestCooking => 'Cooking';

  @override
  String get interestBuilding => 'Building';

  @override
  String get learningLanguage => 'Learning language';

  @override
  String get parentLanguage => 'Parent language';

  @override
  String get decimalSeparator => 'Decimal separator';

  @override
  String dailyLimit(int minutes) {
    return 'Daily limit: $minutes min';
  }

  @override
  String get earlyLimitInfo =>
      'Early years sessions stop automatically after 10 minutes. No answers are recorded.';

  @override
  String get ttsEnabled => 'Read instructions aloud';

  @override
  String hello(String name) {
    return 'Hello $name!';
  }

  @override
  String get learnerHomeSoon => 'Your activities are coming soon.';

  @override
  String get backToProfiles => 'Back to profiles';

  @override
  String get lockParentArea => 'Lock parent area';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSpanish => 'Español';

  @override
  String get backup => 'Backup';

  @override
  String get backupInfo =>
      'Backups are encrypted with the parent PIN and stay on this device. Copy the .omni file by USB cable to move it.';

  @override
  String backupFolder(String path) {
    return 'Folder: $path';
  }

  @override
  String get backupExport => 'Export a backup';

  @override
  String backupExportDone(String fileName) {
    return 'Backup saved: $fileName';
  }

  @override
  String get backupRestore => 'Restore';

  @override
  String get backupRestoreConfirm =>
      'Replace all profiles and progress on this device with this backup?';

  @override
  String backupRestoreDone(int count) {
    return '$count profile(s) restored.';
  }

  @override
  String get backupWrongPin => 'Wrong PIN or damaged file.';

  @override
  String get backupInvalidFile => 'This file is not a valid OmniLearn backup.';

  @override
  String get backupNoFiles => 'No backup found in this folder.';

  @override
  String get backupEnterBackupPin =>
      'Enter the parent PIN used for this backup';
}
