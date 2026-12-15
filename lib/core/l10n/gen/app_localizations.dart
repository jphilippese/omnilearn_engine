import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'OmniLearn'**
  String get appTitle;

  /// No description provided for @whoIsLearning.
  ///
  /// In en, this message translates to:
  /// **'Who is learning today?'**
  String get whoIsLearning;

  /// No description provided for @noProfilesYet.
  ///
  /// In en, this message translates to:
  /// **'No profiles yet. Ask a parent to create one.'**
  String get noProfilesYet;

  /// No description provided for @parentArea.
  ///
  /// In en, this message translates to:
  /// **'Parent area'**
  String get parentArea;

  /// No description provided for @enterParentPin.
  ///
  /// In en, this message translates to:
  /// **'Enter the parent PIN'**
  String get enterParentPin;

  /// No description provided for @createParentPin.
  ///
  /// In en, this message translates to:
  /// **'Create a 4-digit parent PIN'**
  String get createParentPin;

  /// No description provided for @confirmParentPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm the parent PIN'**
  String get confirmParentPin;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'The PINs do not match. Try again.'**
  String get pinMismatch;

  /// No description provided for @wrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN'**
  String get wrongPin;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait {seconds} s.'**
  String tooManyAttempts(int seconds);

  /// No description provided for @deleteDigit.
  ///
  /// In en, this message translates to:
  /// **'Delete digit'**
  String get deleteDigit;

  /// No description provided for @profiles.
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get profiles;

  /// No description provided for @addProfile.
  ///
  /// In en, this message translates to:
  /// **'Add a profile'**
  String get addProfile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @deleteProfile.
  ///
  /// In en, this message translates to:
  /// **'Delete profile'**
  String get deleteProfile;

  /// No description provided for @deleteProfileConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}\'s profile and all their progress?'**
  String deleteProfileConfirm(String name);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @displayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'First name or nickname'**
  String get displayNameLabel;

  /// No description provided for @displayNameHelper.
  ///
  /// In en, this message translates to:
  /// **'No surname, no e-mail.'**
  String get displayNameHelper;

  /// No description provided for @displayNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a first name or nickname (max 30 characters).'**
  String get displayNameRequired;

  /// No description provided for @avatar.
  ///
  /// In en, this message translates to:
  /// **'Avatar'**
  String get avatar;

  /// No description provided for @ageBand.
  ///
  /// In en, this message translates to:
  /// **'Age group'**
  String get ageBand;

  /// No description provided for @ageEarly.
  ///
  /// In en, this message translates to:
  /// **'Early years (3–5)'**
  String get ageEarly;

  /// No description provided for @agePrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary (6–10)'**
  String get agePrimary;

  /// No description provided for @ageMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle school (11–14)'**
  String get ageMiddle;

  /// No description provided for @ageHigh.
  ///
  /// In en, this message translates to:
  /// **'High school (15–18)'**
  String get ageHigh;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @roleLearner.
  ///
  /// In en, this message translates to:
  /// **'Learner'**
  String get roleLearner;

  /// No description provided for @roleTutor.
  ///
  /// In en, this message translates to:
  /// **'Tutor'**
  String get roleTutor;

  /// No description provided for @roleEarly.
  ///
  /// In en, this message translates to:
  /// **'Guided activities'**
  String get roleEarly;

  /// No description provided for @tutoredProfiles.
  ///
  /// In en, this message translates to:
  /// **'Profiles this tutor can guide'**
  String get tutoredProfiles;

  /// No description provided for @interests.
  ///
  /// In en, this message translates to:
  /// **'Interests (up to 3)'**
  String get interests;

  /// No description provided for @interestSpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get interestSpace;

  /// No description provided for @interestAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get interestAnimals;

  /// No description provided for @interestSport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get interestSport;

  /// No description provided for @interestMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get interestMusic;

  /// No description provided for @interestCooking.
  ///
  /// In en, this message translates to:
  /// **'Cooking'**
  String get interestCooking;

  /// No description provided for @interestBuilding.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get interestBuilding;

  /// No description provided for @learningLanguage.
  ///
  /// In en, this message translates to:
  /// **'Learning language'**
  String get learningLanguage;

  /// No description provided for @parentLanguage.
  ///
  /// In en, this message translates to:
  /// **'Parent language'**
  String get parentLanguage;

  /// No description provided for @decimalSeparator.
  ///
  /// In en, this message translates to:
  /// **'Decimal separator'**
  String get decimalSeparator;

  /// No description provided for @dailyLimit.
  ///
  /// In en, this message translates to:
  /// **'Daily limit: {minutes} min'**
  String dailyLimit(int minutes);

  /// No description provided for @earlyLimitInfo.
  ///
  /// In en, this message translates to:
  /// **'Early years sessions stop automatically after 10 minutes. No answers are recorded.'**
  String get earlyLimitInfo;

  /// No description provided for @ttsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Read instructions aloud'**
  String get ttsEnabled;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}!'**
  String hello(String name);

  /// No description provided for @learnerHomeSoon.
  ///
  /// In en, this message translates to:
  /// **'Your activities are coming soon.'**
  String get learnerHomeSoon;

  /// No description provided for @backToProfiles.
  ///
  /// In en, this message translates to:
  /// **'Back to profiles'**
  String get backToProfiles;

  /// No description provided for @lockParentArea.
  ///
  /// In en, this message translates to:
  /// **'Lock parent area'**
  String get lockParentArea;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @backupInfo.
  ///
  /// In en, this message translates to:
  /// **'Backups are encrypted with the parent PIN and stay on this device. Copy the .omni file by USB cable to move it.'**
  String get backupInfo;

  /// No description provided for @backupFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder: {path}'**
  String backupFolder(String path);

  /// No description provided for @backupExport.
  ///
  /// In en, this message translates to:
  /// **'Export a backup'**
  String get backupExport;

  /// No description provided for @backupExportDone.
  ///
  /// In en, this message translates to:
  /// **'Backup saved: {fileName}'**
  String backupExportDone(String fileName);

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestore;

  /// No description provided for @backupRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace all profiles and progress on this device with this backup?'**
  String get backupRestoreConfirm;

  /// No description provided for @backupRestoreDone.
  ///
  /// In en, this message translates to:
  /// **'{count} profile(s) restored.'**
  String backupRestoreDone(int count);

  /// No description provided for @backupWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN or damaged file.'**
  String get backupWrongPin;

  /// No description provided for @backupInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'This file is not a valid OmniLearn backup.'**
  String get backupInvalidFile;

  /// No description provided for @backupNoFiles.
  ///
  /// In en, this message translates to:
  /// **'No backup found in this folder.'**
  String get backupNoFiles;

  /// No description provided for @backupEnterBackupPin.
  ///
  /// In en, this message translates to:
  /// **'Enter the parent PIN used for this backup'**
  String get backupEnterBackupPin;

  /// No description provided for @fmPromptRepresent.
  ///
  /// In en, this message translates to:
  /// **'Cut the shape into equal parts and color this fraction.'**
  String get fmPromptRepresent;

  /// No description provided for @fmPromptEquivalent.
  ///
  /// In en, this message translates to:
  /// **'Build a fraction equal to the model.'**
  String get fmPromptEquivalent;

  /// No description provided for @fmPromptEquivalentParts.
  ///
  /// In en, this message translates to:
  /// **'Build a fraction equal to the model, using {parts} equal parts.'**
  String fmPromptEquivalentParts(int parts);

  /// No description provided for @fmPromptAdd.
  ///
  /// In en, this message translates to:
  /// **'Build the result of the addition.'**
  String get fmPromptAdd;

  /// No description provided for @fmParts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 part} other{{count} parts}}'**
  String fmParts(int count);

  /// No description provided for @fmMoreParts.
  ///
  /// In en, this message translates to:
  /// **'More parts'**
  String get fmMoreParts;

  /// No description provided for @fmFewerParts.
  ///
  /// In en, this message translates to:
  /// **'Fewer parts'**
  String get fmFewerParts;

  /// No description provided for @fmOverlay.
  ///
  /// In en, this message translates to:
  /// **'Overlay the model'**
  String get fmOverlay;

  /// No description provided for @fmClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get fmClear;

  /// No description provided for @fmCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get fmCheck;

  /// No description provided for @fmModelSemantics.
  ///
  /// In en, this message translates to:
  /// **'{shaded} of {parts} parts colored'**
  String fmModelSemantics(int shaded, int parts);

  /// No description provided for @fmCorrect.
  ///
  /// In en, this message translates to:
  /// **'Well done! That\'s right.'**
  String get fmCorrect;

  /// No description provided for @fmEmpty.
  ///
  /// In en, this message translates to:
  /// **'Color some parts first.'**
  String get fmEmpty;

  /// No description provided for @fmWrongDenominator.
  ///
  /// In en, this message translates to:
  /// **'The amount is right, but cut the shape into {parts} parts.'**
  String fmWrongDenominator(int parts);

  /// No description provided for @fmAddNumDen.
  ///
  /// In en, this message translates to:
  /// **'Careful: we don\'t add the denominators! Cut both fractions into parts of the same size first, then count the parts.'**
  String get fmAddNumDen;

  /// No description provided for @fmTooMuch.
  ///
  /// In en, this message translates to:
  /// **'Too much is colored. Compare with the model.'**
  String get fmTooMuch;

  /// No description provided for @fmTooLittle.
  ///
  /// In en, this message translates to:
  /// **'Not enough is colored. Compare with the model.'**
  String get fmTooLittle;

  /// No description provided for @kpBackspace.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get kpBackspace;

  /// No description provided for @kpClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get kpClear;

  /// No description provided for @kpFraction.
  ///
  /// In en, this message translates to:
  /// **'Fraction bar'**
  String get kpFraction;

  /// No description provided for @kpSign.
  ///
  /// In en, this message translates to:
  /// **'Change sign'**
  String get kpSign;

  /// No description provided for @kpDecimal.
  ///
  /// In en, this message translates to:
  /// **'Decimal point'**
  String get kpDecimal;

  /// No description provided for @ssPrompt.
  ///
  /// In en, this message translates to:
  /// **'Solve for {variable}, one step at a time.'**
  String ssPrompt(String variable);

  /// No description provided for @ssStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String ssStepLabel(int current, int total);

  /// No description provided for @ssChooseOperation.
  ///
  /// In en, this message translates to:
  /// **'Build the operation to apply to both sides:'**
  String get ssChooseOperation;

  /// No description provided for @ssOperatorAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get ssOperatorAdd;

  /// No description provided for @ssOperatorSubtract.
  ///
  /// In en, this message translates to:
  /// **'Subtract'**
  String get ssOperatorSubtract;

  /// No description provided for @ssOperatorMultiply.
  ///
  /// In en, this message translates to:
  /// **'Multiply'**
  String get ssOperatorMultiply;

  /// No description provided for @ssOperatorDivide.
  ///
  /// In en, this message translates to:
  /// **'Divide'**
  String get ssOperatorDivide;

  /// No description provided for @ssApply.
  ///
  /// In en, this message translates to:
  /// **'Apply to both sides'**
  String get ssApply;

  /// No description provided for @ssAppliedOperation.
  ///
  /// In en, this message translates to:
  /// **'Both sides: {operation}'**
  String ssAppliedOperation(String operation);

  /// No description provided for @ssComputeResult.
  ///
  /// In en, this message translates to:
  /// **'Compute the new right-hand side:'**
  String get ssComputeResult;

  /// No description provided for @ssCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get ssCheck;

  /// No description provided for @ssHint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get ssHint;

  /// No description provided for @ssHintLevel.
  ///
  /// In en, this message translates to:
  /// **'Hint {level}/{max}'**
  String ssHintLevel(int level, int max);

  /// No description provided for @ssHintOp1.
  ///
  /// In en, this message translates to:
  /// **'Look at what is done to {variable}. Which operation would undo it?'**
  String ssHintOp1(String variable);

  /// No description provided for @ssHintOp2.
  ///
  /// In en, this message translates to:
  /// **'To undo \"{term}\", use the inverse operation.'**
  String ssHintOp2(String term);

  /// No description provided for @ssHintOp3.
  ///
  /// In en, this message translates to:
  /// **'Apply \"{operation}\" to both sides.'**
  String ssHintOp3(String operation);

  /// No description provided for @ssHintRes1.
  ///
  /// In en, this message translates to:
  /// **'Apply the same operation to the right-hand side.'**
  String get ssHintRes1;

  /// No description provided for @ssHintRes2.
  ///
  /// In en, this message translates to:
  /// **'Compute {expression}.'**
  String ssHintRes2(String expression);

  /// No description provided for @ssHintRes3.
  ///
  /// In en, this message translates to:
  /// **'{expression} = {result}'**
  String ssHintRes3(String expression, String result);

  /// No description provided for @ssFbOperationAccepted.
  ///
  /// In en, this message translates to:
  /// **'Good choice! Now compute the result.'**
  String get ssFbOperationAccepted;

  /// No description provided for @ssFbStepCompleted.
  ///
  /// In en, this message translates to:
  /// **'Correct! On to the next step.'**
  String get ssFbStepCompleted;

  /// No description provided for @ssFbSolved.
  ///
  /// In en, this message translates to:
  /// **'Solved: {solution}'**
  String ssFbSolved(String solution);

  /// No description provided for @ssFbIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Complete the block before checking.'**
  String get ssFbIncomplete;

  /// No description provided for @ssFbInverse.
  ///
  /// In en, this message translates to:
  /// **'That repeats the operation instead of undoing it. Use the inverse operation.'**
  String get ssFbInverse;

  /// No description provided for @ssFbWrongOperand.
  ///
  /// In en, this message translates to:
  /// **'Right kind of operation, but check the number.'**
  String get ssFbWrongOperand;

  /// No description provided for @ssFbNotStrategic.
  ///
  /// In en, this message translates to:
  /// **'That\'s allowed, but it doesn\'t isolate {variable} yet. What should be undone first?'**
  String ssFbNotStrategic(String variable);

  /// No description provided for @ssFbZero.
  ///
  /// In en, this message translates to:
  /// **'You can\'t multiply or divide both sides by 0.'**
  String get ssFbZero;

  /// No description provided for @ssFbOneSide.
  ///
  /// In en, this message translates to:
  /// **'Whatever you do to one side, do it to the other side too!'**
  String get ssFbOneSide;

  /// No description provided for @ssFbDivideAsSubtract.
  ///
  /// In en, this message translates to:
  /// **'The number multiplies {variable}: divide by it, don\'t subtract it.'**
  String ssFbDivideAsSubtract(String variable);

  /// No description provided for @ssFbWrongResult.
  ///
  /// In en, this message translates to:
  /// **'Check your calculation.'**
  String get ssFbWrongResult;

  /// No description provided for @daPrompt.
  ///
  /// In en, this message translates to:
  /// **'Convert {start} into {target}: drag the conversion factors into the chain.'**
  String daPrompt(String start, String target);

  /// No description provided for @daSigFigsRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the answer with {count} significant figures.'**
  String daSigFigsRequired(int count);

  /// No description provided for @daDropHere.
  ///
  /// In en, this message translates to:
  /// **'Drop a factor here'**
  String get daDropHere;

  /// No description provided for @daRemainingUnits.
  ///
  /// In en, this message translates to:
  /// **'Remaining units: {units}'**
  String daRemainingUnits(String units);

  /// No description provided for @daTray.
  ///
  /// In en, this message translates to:
  /// **'Conversion factors'**
  String get daTray;

  /// No description provided for @daTapToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tap to add to the chain'**
  String get daTapToAdd;

  /// No description provided for @daFlip.
  ///
  /// In en, this message translates to:
  /// **'Flip the factor'**
  String get daFlip;

  /// No description provided for @daRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the factor'**
  String get daRemove;

  /// No description provided for @daCheckUnits.
  ///
  /// In en, this message translates to:
  /// **'Check the units'**
  String get daCheckUnits;

  /// No description provided for @daComputeValue.
  ///
  /// In en, this message translates to:
  /// **'The units are right. Now compute the value:'**
  String get daComputeValue;

  /// No description provided for @daEditChain.
  ///
  /// In en, this message translates to:
  /// **'Edit the chain'**
  String get daEditChain;

  /// No description provided for @daFbInverted.
  ///
  /// In en, this message translates to:
  /// **'This factor is upside down: its units don\'t cancel. Flip it!'**
  String get daFbInverted;

  /// No description provided for @daFbUnrelated.
  ///
  /// In en, this message translates to:
  /// **'This factor doesn\'t cancel any unit. Is it useful here?'**
  String get daFbUnrelated;

  /// No description provided for @daFbEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add at least one conversion factor.'**
  String get daFbEmpty;

  /// No description provided for @daFbUnitsMismatch.
  ///
  /// In en, this message translates to:
  /// **'The remaining units are not {target} yet. Which unit still has to cancel?'**
  String daFbUnitsMismatch(String target);

  /// No description provided for @daFbUnitsOk.
  ///
  /// In en, this message translates to:
  /// **'Well done, the units cancel correctly!'**
  String get daFbUnitsOk;

  /// No description provided for @daFbWrongValue.
  ///
  /// In en, this message translates to:
  /// **'The value is not right. Multiply the numerators, then divide by the denominators.'**
  String get daFbWrongValue;

  /// No description provided for @daFbWrongSigFigs.
  ///
  /// In en, this message translates to:
  /// **'Right value, but round it to {count} significant figures.'**
  String daFbWrongSigFigs(int count);

  /// No description provided for @daFbCorrect.
  ///
  /// In en, this message translates to:
  /// **'Excellent! Conversion complete.'**
  String get daFbCorrect;

  /// No description provided for @sessionWarmUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Warm-up {position}/{total}'**
  String sessionWarmUpTitle(int position, int total);

  /// No description provided for @sessionPracticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity {position}/{total}'**
  String sessionPracticeTitle(int position, int total);

  /// No description provided for @sessionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get sessionNext;

  /// No description provided for @sessionFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get sessionFinish;

  /// No description provided for @sessionDone.
  ///
  /// In en, this message translates to:
  /// **'Session complete! Great work.'**
  String get sessionDone;

  /// No description provided for @sessionBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to my home'**
  String get sessionBackHome;

  /// No description provided for @sessionTimeUp.
  ///
  /// In en, this message translates to:
  /// **'That\'s all the screen time for today. Your progress is saved: see you tomorrow!'**
  String get sessionTimeUp;

  /// No description provided for @sessionWarmUpExpired.
  ///
  /// In en, this message translates to:
  /// **'60 seconds are up for this review. We\'ll see it again soon.'**
  String get sessionWarmUpExpired;

  /// No description provided for @sessionLoadError.
  ///
  /// In en, this message translates to:
  /// **'This activity can\'t be opened.'**
  String get sessionLoadError;

  /// No description provided for @homeResume.
  ///
  /// In en, this message translates to:
  /// **'Resume where I left off'**
  String get homeResume;

  /// No description provided for @homeWarmUp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Warm-up: 1 quick review} other{Warm-up: {count} quick reviews}}'**
  String homeWarmUp(int count);

  /// No description provided for @homeTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute left today} other{{minutes} minutes left today}}'**
  String homeTimeLeft(int minutes);

  /// No description provided for @homeTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Screen time is over for today. See you tomorrow!'**
  String get homeTimeUp;

  /// No description provided for @homePath.
  ///
  /// In en, this message translates to:
  /// **'My path'**
  String get homePath;

  /// No description provided for @homeMastery.
  ///
  /// In en, this message translates to:
  /// **'Mastery: {percent} %'**
  String homeMastery(int percent);

  /// No description provided for @homeRecommendedFirst.
  ///
  /// In en, this message translates to:
  /// **'Recommended first: {concepts}'**
  String homeRecommendedFirst(String concepts);

  /// No description provided for @readAloud.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get readAloud;

  /// No description provided for @readAloudUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No offline voice is installed for this language on this device.'**
  String get readAloudUnavailable;

  /// No description provided for @tutorGuideSection.
  ///
  /// In en, this message translates to:
  /// **'Guide a younger learner'**
  String get tutorGuideSection;

  /// No description provided for @tutorGuideOne.
  ///
  /// In en, this message translates to:
  /// **'Guide {name}'**
  String tutorGuideOne(String name);

  /// No description provided for @tutorNoTutees.
  ///
  /// In en, this message translates to:
  /// **'No learner is linked to you yet. Ask a parent.'**
  String get tutorNoTutees;

  /// No description provided for @tutorSessionBanner.
  ///
  /// In en, this message translates to:
  /// **'Tutored session: {name} works, you guide.'**
  String tutorSessionBanner(String name);

  /// No description provided for @tutorPanel.
  ///
  /// In en, this message translates to:
  /// **'Tutor notes'**
  String get tutorPanel;

  /// No description provided for @tutorExpectedAnswer.
  ///
  /// In en, this message translates to:
  /// **'Expected answer: {answer}'**
  String tutorExpectedAnswer(String answer);

  /// No description provided for @tutorExpectedStep.
  ///
  /// In en, this message translates to:
  /// **'Expected move: {step}'**
  String tutorExpectedStep(String step);

  /// No description provided for @tutorNoError.
  ///
  /// In en, this message translates to:
  /// **'No typical error detected yet. Let them try before helping.'**
  String get tutorNoError;

  /// No description provided for @tutorDetectedError.
  ///
  /// In en, this message translates to:
  /// **'Detected error: {description}'**
  String tutorDetectedError(String description);

  /// No description provided for @tutorAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask: {question}'**
  String tutorAsk(String question);

  /// No description provided for @tutorHints.
  ///
  /// In en, this message translates to:
  /// **'Hints to give one at a time:'**
  String get tutorHints;

  /// No description provided for @tutorTuteeTimeUp.
  ///
  /// In en, this message translates to:
  /// **'{name} has used today\'s screen time.'**
  String tutorTuteeTimeUp(String name);

  /// No description provided for @earlyActivities.
  ///
  /// In en, this message translates to:
  /// **'Let\'s play together'**
  String get earlyActivities;

  /// No description provided for @earlyWithAdult.
  ///
  /// In en, this message translates to:
  /// **'Play with an adult nearby.'**
  String get earlyWithAdult;

  /// No description provided for @earlyCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get earlyCount;

  /// No description provided for @earlyCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get earlyCompare;

  /// No description provided for @earlySort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get earlySort;

  /// No description provided for @earlyCountPrompt.
  ///
  /// In en, this message translates to:
  /// **'How many are there? Count them with your finger.'**
  String get earlyCountPrompt;

  /// No description provided for @earlyCompareMore.
  ///
  /// In en, this message translates to:
  /// **'Where are there more? Touch the group, or say the same.'**
  String get earlyCompareMore;

  /// No description provided for @earlyCompareFewer.
  ///
  /// In en, this message translates to:
  /// **'Where are there fewer? Touch the group, or say the same.'**
  String get earlyCompareFewer;

  /// No description provided for @earlySame.
  ///
  /// In en, this message translates to:
  /// **'The same!'**
  String get earlySame;

  /// No description provided for @earlySortSize.
  ///
  /// In en, this message translates to:
  /// **'Put the small ones in the small basket and the big ones in the big basket.'**
  String get earlySortSize;

  /// No description provided for @earlySortColor.
  ///
  /// In en, this message translates to:
  /// **'Put the red ones in the red basket and the blue ones in the blue basket.'**
  String get earlySortColor;

  /// No description provided for @earlySortPickFirst.
  ///
  /// In en, this message translates to:
  /// **'Touch an object first, then a basket.'**
  String get earlySortPickFirst;

  /// No description provided for @earlyBasketSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get earlyBasketSmall;

  /// No description provided for @earlyBasketBig.
  ///
  /// In en, this message translates to:
  /// **'Big'**
  String get earlyBasketBig;

  /// No description provided for @earlyBasketRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get earlyBasketRed;

  /// No description provided for @earlyBasketBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get earlyBasketBlue;

  /// No description provided for @earlyWellDone.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get earlyWellDone;

  /// No description provided for @earlyTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Almost! Try again.'**
  String get earlyTryAgain;

  /// No description provided for @earlyAgain.
  ///
  /// In en, this message translates to:
  /// **'Again!'**
  String get earlyAgain;

  /// No description provided for @earlySessionOver.
  ///
  /// In en, this message translates to:
  /// **'That\'s all for today. Well done for playing!'**
  String get earlySessionOver;

  /// No description provided for @sessionPlacementTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to start? {position}/{total}'**
  String sessionPlacementTitle(int position, int total);

  /// No description provided for @assessmentNoHints.
  ///
  /// In en, this message translates to:
  /// **'Quick check: no hints, do your best!'**
  String get assessmentNoHints;

  /// No description provided for @assessmentRecall.
  ///
  /// In en, this message translates to:
  /// **'Do you still remember? No hints.'**
  String get assessmentRecall;

  /// No description provided for @assessmentSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip to the next one'**
  String get assessmentSkip;

  /// No description provided for @homePlacement.
  ///
  /// In en, this message translates to:
  /// **'Start with a short quiz to find your level'**
  String get homePlacement;

  /// No description provided for @homePlacementSkipInfo.
  ///
  /// In en, this message translates to:
  /// **'You can also choose a topic directly below.'**
  String get homePlacementSkipInfo;

  /// No description provided for @progressOpen.
  ///
  /// In en, this message translates to:
  /// **'View progress'**
  String get progressOpen;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s progress'**
  String progressTitle(String name);

  /// No description provided for @progressLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Calculated on this device only.'**
  String get progressLocalOnly;

  /// No description provided for @progressScreenTime.
  ///
  /// In en, this message translates to:
  /// **'Screen time, last 7 days: {minutes} min'**
  String progressScreenTime(int minutes);

  /// No description provided for @progressMastery.
  ///
  /// In en, this message translates to:
  /// **'Mastery along the path'**
  String get progressMastery;

  /// No description provided for @progressMasteryDetail.
  ///
  /// In en, this message translates to:
  /// **'Procedural {procedural} % · Conceptual {conceptual} %'**
  String progressMasteryDetail(int procedural, int conceptual);

  /// No description provided for @progressMisconceptions.
  ///
  /// In en, this message translates to:
  /// **'Most frequent typical errors'**
  String get progressMisconceptions;

  /// No description provided for @progressMisconceptionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{once} other{{count} times}}'**
  String progressMisconceptionCount(int count);

  /// No description provided for @progressRemediation.
  ///
  /// In en, this message translates to:
  /// **'Suggested review: {concept}'**
  String progressRemediation(String concept);

  /// No description provided for @progressNoMisconception.
  ///
  /// In en, this message translates to:
  /// **'No typical error detected yet.'**
  String get progressNoMisconception;

  /// No description provided for @progressTests.
  ///
  /// In en, this message translates to:
  /// **'Before / after tests'**
  String get progressTests;

  /// No description provided for @progressTestRow.
  ///
  /// In en, this message translates to:
  /// **'Before {pre} · After {post} · Gain {gain}'**
  String progressTestRow(String pre, String post, String gain);

  /// No description provided for @progressMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastery confirmed'**
  String get progressMastered;

  /// No description provided for @progressTutored.
  ///
  /// In en, this message translates to:
  /// **'Tutored sessions: {count, plural, =1{1 answer} other{{count} answers}}, {minutes} min'**
  String progressTutored(int count, int minutes);

  /// No description provided for @progressEarly.
  ///
  /// In en, this message translates to:
  /// **'Early years activities record no data: nothing to show here.'**
  String get progressEarly;

  /// No description provided for @progressNoData.
  ///
  /// In en, this message translates to:
  /// **'No activity yet.'**
  String get progressNoData;

  /// No description provided for @fxPromptRebuild.
  ///
  /// In en, this message translates to:
  /// **'Build the formula for {target} ({name}).'**
  String fxPromptRebuild(String target, String name);

  /// No description provided for @fxPromptIsolate.
  ///
  /// In en, this message translates to:
  /// **'Isolate {target} in the given formula.'**
  String fxPromptIsolate(String target);

  /// No description provided for @fxGiven.
  ///
  /// In en, this message translates to:
  /// **'Given formula:'**
  String get fxGiven;

  /// No description provided for @fxTop.
  ///
  /// In en, this message translates to:
  /// **'Top (numerator)'**
  String get fxTop;

  /// No description provided for @fxBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom (denominator)'**
  String get fxBottom;

  /// No description provided for @fxEmptySide.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get fxEmptySide;

  /// No description provided for @fxTiles.
  ///
  /// In en, this message translates to:
  /// **'Quantities'**
  String get fxTiles;

  /// No description provided for @fxAddTop.
  ///
  /// In en, this message translates to:
  /// **'Put {symbol} on top'**
  String fxAddTop(String symbol);

  /// No description provided for @fxAddBottom.
  ///
  /// In en, this message translates to:
  /// **'Put {symbol} at the bottom'**
  String fxAddBottom(String symbol);

  /// No description provided for @fxPower.
  ///
  /// In en, this message translates to:
  /// **'Change the power'**
  String get fxPower;

  /// No description provided for @fxMove.
  ///
  /// In en, this message translates to:
  /// **'Move to the other side'**
  String get fxMove;

  /// No description provided for @fxRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get fxRemove;

  /// No description provided for @fxCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get fxCheck;

  /// No description provided for @fxHint1.
  ///
  /// In en, this message translates to:
  /// **'When {target} gets bigger, which quantities get bigger too? They go on top.'**
  String fxHint1(String target);

  /// No description provided for @fxHint2.
  ///
  /// In en, this message translates to:
  /// **'On top: {top}.'**
  String fxHint2(String top);

  /// No description provided for @fxHint3.
  ///
  /// In en, this message translates to:
  /// **'The formula is {formula}.'**
  String fxHint3(String formula);

  /// No description provided for @fxEmpty.
  ///
  /// In en, this message translates to:
  /// **'Place some quantities first.'**
  String get fxEmpty;

  /// No description provided for @fxInverted.
  ///
  /// In en, this message translates to:
  /// **'It is upside down: what is on top should be at the bottom.'**
  String get fxInverted;

  /// No description provided for @fxMissing.
  ///
  /// In en, this message translates to:
  /// **'A quantity is missing.'**
  String get fxMissing;

  /// No description provided for @fxExtra.
  ///
  /// In en, this message translates to:
  /// **'One quantity is not needed.'**
  String get fxExtra;

  /// No description provided for @fxWrongPlacement.
  ///
  /// In en, this message translates to:
  /// **'Right quantities, but one is in the wrong place or has the wrong power.'**
  String get fxWrongPlacement;

  /// No description provided for @fxCorrect.
  ///
  /// In en, this message translates to:
  /// **'Well done! {formula}'**
  String fxCorrect(String formula);

  /// No description provided for @dbPrompt.
  ///
  /// In en, this message translates to:
  /// **'Balance the equation: adjust the coefficients.'**
  String get dbPrompt;

  /// No description provided for @dbReactants.
  ///
  /// In en, this message translates to:
  /// **'Reactants'**
  String get dbReactants;

  /// No description provided for @dbProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get dbProducts;

  /// No description provided for @dbIncrease.
  ///
  /// In en, this message translates to:
  /// **'More {formula}'**
  String dbIncrease(String formula);

  /// No description provided for @dbDecrease.
  ///
  /// In en, this message translates to:
  /// **'Less {formula}'**
  String dbDecrease(String formula);

  /// No description provided for @dbSubscriptLabel.
  ///
  /// In en, this message translates to:
  /// **'subscript {n} in {formula}'**
  String dbSubscriptLabel(int n, String formula);

  /// No description provided for @dbAtomCount.
  ///
  /// In en, this message translates to:
  /// **'Atom count'**
  String get dbAtomCount;

  /// No description provided for @dbLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get dbLeft;

  /// No description provided for @dbRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get dbRight;

  /// No description provided for @dbElementRow.
  ///
  /// In en, this message translates to:
  /// **'{element}: {left} on the left, {right} on the right'**
  String dbElementRow(String element, int left, int right);

  /// No description provided for @dbBalanceTilted.
  ///
  /// In en, this message translates to:
  /// **'The balance is tilted.'**
  String get dbBalanceTilted;

  /// No description provided for @dbBalanceLevel.
  ///
  /// In en, this message translates to:
  /// **'The balance is level.'**
  String get dbBalanceLevel;

  /// No description provided for @dbCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get dbCheck;

  /// No description provided for @dbUnbalanced.
  ///
  /// In en, this message translates to:
  /// **'Not balanced yet: look at the red rows.'**
  String get dbUnbalanced;

  /// No description provided for @dbNotLowest.
  ///
  /// In en, this message translates to:
  /// **'Balanced, but every coefficient can be divided by the same number.'**
  String get dbNotLowest;

  /// No description provided for @dbChangeSubscript.
  ///
  /// In en, this message translates to:
  /// **'The small numbers belong to the substance: changing them makes a different substance. Change the coefficient in front instead.'**
  String get dbChangeSubscript;

  /// No description provided for @dbCorrect.
  ///
  /// In en, this message translates to:
  /// **'Balanced! {equation}'**
  String dbCorrect(String equation);

  /// No description provided for @dbHint1.
  ///
  /// In en, this message translates to:
  /// **'Count each element on both sides. Start with the element that appears in the fewest substances.'**
  String get dbHint1;

  /// No description provided for @dbHint2.
  ///
  /// In en, this message translates to:
  /// **'Look at {element}: {left} on the left, {right} on the right.'**
  String dbHint2(String element, int left, int right);

  /// No description provided for @dbHint2Done.
  ///
  /// In en, this message translates to:
  /// **'Every element is balanced: can the coefficients be smaller?'**
  String get dbHint2Done;

  /// No description provided for @dbHint3.
  ///
  /// In en, this message translates to:
  /// **'The coefficients are {coefficients}.'**
  String dbHint3(String coefficients);

  /// No description provided for @reviewPreview.
  ///
  /// In en, this message translates to:
  /// **'Reviewer preview'**
  String get reviewPreview;

  /// No description provided for @reviewPreviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Development build only: every item can be played here, reviewed or not. Nothing is recorded.'**
  String get reviewPreviewNotice;

  /// No description provided for @reviewFounderChecked.
  ///
  /// In en, this message translates to:
  /// **'checked by the founder'**
  String get reviewFounderChecked;

  /// No description provided for @reviewExpertReviewed.
  ///
  /// In en, this message translates to:
  /// **'reviewed by a teacher'**
  String get reviewExpertReviewed;

  /// No description provided for @reviewDraft.
  ///
  /// In en, this message translates to:
  /// **'draft'**
  String get reviewDraft;

  /// No description provided for @reviewExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected answer: {answer}'**
  String reviewExpected(String answer);

  /// No description provided for @reviewContentLanguage.
  ///
  /// In en, this message translates to:
  /// **'Content language'**
  String get reviewContentLanguage;

  /// No description provided for @reviewRestart.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get reviewRestart;

  /// No description provided for @reviewSource.
  ///
  /// In en, this message translates to:
  /// **'Licence {license} · {source}'**
  String reviewSource(String license, String source);

  /// No description provided for @reviewAttempt.
  ///
  /// In en, this message translates to:
  /// **'Last answer: {result}'**
  String reviewAttempt(String result);

  /// No description provided for @reviewCorrect.
  ///
  /// In en, this message translates to:
  /// **'correct'**
  String get reviewCorrect;

  /// No description provided for @reviewWrong.
  ///
  /// In en, this message translates to:
  /// **'wrong'**
  String get reviewWrong;

  /// No description provided for @reviewLoadError.
  ///
  /// In en, this message translates to:
  /// **'This item cannot be loaded: {error}'**
  String reviewLoadError(String error);

  /// No description provided for @fmShadeMore.
  ///
  /// In en, this message translates to:
  /// **'Color one more part'**
  String get fmShadeMore;

  /// No description provided for @fmShadeLess.
  ///
  /// In en, this message translates to:
  /// **'Uncolor one part'**
  String get fmShadeLess;

  /// No description provided for @fmShaded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No part colored} =1{1 part colored} other{{count} parts colored}}'**
  String fmShaded(int count);

  /// No description provided for @earlyObjectLabel.
  ///
  /// In en, this message translates to:
  /// **'{size} {color} {shape}'**
  String earlyObjectLabel(String size, String color, String shape);

  /// No description provided for @earlySmall.
  ///
  /// In en, this message translates to:
  /// **'small'**
  String get earlySmall;

  /// No description provided for @earlyBig.
  ///
  /// In en, this message translates to:
  /// **'big'**
  String get earlyBig;

  /// No description provided for @earlyRed.
  ///
  /// In en, this message translates to:
  /// **'red'**
  String get earlyRed;

  /// No description provided for @earlyBlue.
  ///
  /// In en, this message translates to:
  /// **'blue'**
  String get earlyBlue;

  /// No description provided for @earlyApple.
  ///
  /// In en, this message translates to:
  /// **'apple'**
  String get earlyApple;

  /// No description provided for @earlyStar.
  ///
  /// In en, this message translates to:
  /// **'star'**
  String get earlyStar;

  /// No description provided for @earlyBlock.
  ///
  /// In en, this message translates to:
  /// **'block'**
  String get earlyBlock;

  /// No description provided for @earlyLeftGroup.
  ///
  /// In en, this message translates to:
  /// **'Left group'**
  String get earlyLeftGroup;

  /// No description provided for @earlyRightGroup.
  ///
  /// In en, this message translates to:
  /// **'Right group'**
  String get earlyRightGroup;

  /// No description provided for @earlyCountObjects.
  ///
  /// In en, this message translates to:
  /// **'Objects to count'**
  String get earlyCountObjects;

  /// No description provided for @clubTitle.
  ///
  /// In en, this message translates to:
  /// **'Family Club'**
  String get clubTitle;

  /// No description provided for @clubChallengeTitle.
  ///
  /// In en, this message translates to:
  /// **'This week\'s family challenge'**
  String get clubChallengeTitle;

  /// No description provided for @clubChallengeProgress.
  ///
  /// In en, this message translates to:
  /// **'{progress} / {goal} activities completed together'**
  String clubChallengeProgress(int progress, int goal);

  /// No description provided for @clubChallengeReached.
  ///
  /// In en, this message translates to:
  /// **'Challenge completed — well done, everyone!'**
  String get clubChallengeReached;

  /// No description provided for @clubWallTitle.
  ///
  /// In en, this message translates to:
  /// **'Family achievements'**
  String get clubWallTitle;

  /// No description provided for @clubWallEmpty.
  ///
  /// In en, this message translates to:
  /// **'Achievements will appear here.'**
  String get clubWallEmpty;

  /// No description provided for @clubMastered.
  ///
  /// In en, this message translates to:
  /// **'{name} mastered {concept}'**
  String clubMastered(String name, String concept);

  /// No description provided for @clubPostTest.
  ///
  /// In en, this message translates to:
  /// **'{name} passed the {concept} test'**
  String clubPostTest(String name, String concept);

  /// No description provided for @clubStreak.
  ///
  /// In en, this message translates to:
  /// **'{name}: {days}-day streak'**
  String clubStreak(String name, int days);

  /// No description provided for @clubFamilyGoal.
  ///
  /// In en, this message translates to:
  /// **'The whole family reached the weekly challenge'**
  String get clubFamilyGoal;

  /// No description provided for @clubStreakBadge.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{No streak yet} =1{1 day in a row} other{{days} days in a row}}'**
  String clubStreakBadge(int days);

  /// No description provided for @clubSendKudos.
  ///
  /// In en, this message translates to:
  /// **'Send kudos'**
  String get clubSendKudos;

  /// No description provided for @clubKudosTo.
  ///
  /// In en, this message translates to:
  /// **'Kudos for {name}'**
  String clubKudosTo(String name);

  /// No description provided for @clubKudosFrom.
  ///
  /// In en, this message translates to:
  /// **'Who is sending it?'**
  String get clubKudosFrom;

  /// No description provided for @clubKudosPick.
  ///
  /// In en, this message translates to:
  /// **'Choose an encouragement'**
  String get clubKudosPick;

  /// No description provided for @clubKudosSent.
  ///
  /// In en, this message translates to:
  /// **'Kudos sent to {name}!'**
  String clubKudosSent(String name);

  /// No description provided for @kudosWellDone.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get kudosWellDone;

  /// No description provided for @kudosKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going!'**
  String get kudosKeepGoing;

  /// No description provided for @kudosProudOfYou.
  ///
  /// In en, this message translates to:
  /// **'So proud of you!'**
  String get kudosProudOfYou;

  /// No description provided for @kudosGreatTeamwork.
  ///
  /// In en, this message translates to:
  /// **'Great teamwork!'**
  String get kudosGreatTeamwork;

  /// No description provided for @kudosNiceStreak.
  ///
  /// In en, this message translates to:
  /// **'What a streak!'**
  String get kudosNiceStreak;

  /// No description provided for @kudosYouCanDoIt.
  ///
  /// In en, this message translates to:
  /// **'You can do it!'**
  String get kudosYouCanDoIt;

  /// No description provided for @kudosReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Kudos for you'**
  String get kudosReceivedTitle;

  /// No description provided for @kudosReceivedFrom.
  ///
  /// In en, this message translates to:
  /// **'{name}: {message}'**
  String kudosReceivedFrom(String name, String message);

  /// No description provided for @kudosThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks!'**
  String get kudosThanks;

  /// No description provided for @parentWeeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'Weekly family challenge'**
  String get parentWeeklyGoal;

  /// No description provided for @parentWeeklyGoalValue.
  ///
  /// In en, this message translates to:
  /// **'{goal} activities'**
  String parentWeeklyGoalValue(int goal);

  /// No description provided for @parentGoalLess.
  ///
  /// In en, this message translates to:
  /// **'Lower the goal'**
  String get parentGoalLess;

  /// No description provided for @parentGoalMore.
  ///
  /// In en, this message translates to:
  /// **'Raise the goal'**
  String get parentGoalMore;

  /// No description provided for @lessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Understand the concept'**
  String get lessonTitle;

  /// No description provided for @lessonKeyIdea.
  ///
  /// In en, this message translates to:
  /// **'The key idea'**
  String get lessonKeyIdea;

  /// No description provided for @lessonAnalogy.
  ///
  /// In en, this message translates to:
  /// **'Picture it'**
  String get lessonAnalogy;

  /// No description provided for @lessonWorkedExample.
  ///
  /// In en, this message translates to:
  /// **'Worked example'**
  String get lessonWorkedExample;

  /// No description provided for @lessonPitfall.
  ///
  /// In en, this message translates to:
  /// **'Trap to avoid'**
  String get lessonPitfall;

  /// No description provided for @lessonStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {number}'**
  String lessonStepLabel(int number);

  /// No description provided for @lessonRevealStep.
  ///
  /// In en, this message translates to:
  /// **'Show the next step'**
  String get lessonRevealStep;

  /// No description provided for @lessonNextCard.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get lessonNextCard;

  /// No description provided for @lessonPreviousCard.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get lessonPreviousCard;

  /// No description provided for @lessonCardProgress.
  ///
  /// In en, this message translates to:
  /// **'Card {current} of {total}'**
  String lessonCardProgress(int current, int total);

  /// No description provided for @lessonStartPractice.
  ///
  /// In en, this message translates to:
  /// **'Start practising'**
  String get lessonStartPractice;

  /// No description provided for @lessonBackToExercise.
  ///
  /// In en, this message translates to:
  /// **'Back to the exercise'**
  String get lessonBackToExercise;

  /// No description provided for @lessonWrongWay.
  ///
  /// In en, this message translates to:
  /// **'Don\'t do this'**
  String get lessonWrongWay;

  /// No description provided for @lessonRightWay.
  ///
  /// In en, this message translates to:
  /// **'Do this instead'**
  String get lessonRightWay;

  /// No description provided for @lessonUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No lesson for this concept yet.'**
  String get lessonUnavailable;

  /// No description provided for @lessonOpen.
  ///
  /// In en, this message translates to:
  /// **'Lesson'**
  String get lessonOpen;

  /// No description provided for @lessonReview.
  ///
  /// In en, this message translates to:
  /// **'Review the lesson'**
  String get lessonReview;

  /// No description provided for @ageAdult.
  ///
  /// In en, this message translates to:
  /// **'University / Adult'**
  String get ageAdult;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to OmniLearn'**
  String get onboardingTitle;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How will this device be used?'**
  String get onboardingSubtitle;

  /// No description provided for @modeFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get modeFamilyTitle;

  /// No description provided for @modeFamilyInfo.
  ///
  /// In en, this message translates to:
  /// **'A parent creates a 4-digit PIN, then the children\'s profiles.'**
  String get modeFamilyInfo;

  /// No description provided for @modeSoloTitle.
  ///
  /// In en, this message translates to:
  /// **'Independent learner (13+ / university)'**
  String get modeSoloTitle;

  /// No description provided for @modeSoloInfo.
  ///
  /// In en, this message translates to:
  /// **'Create your own profile and start right away. No PIN needed: you can add one later in Settings.'**
  String get modeSoloInfo;

  /// No description provided for @modeClassTitle.
  ///
  /// In en, this message translates to:
  /// **'Tutor / Classroom'**
  String get modeClassTitle;

  /// No description provided for @modeClassInfo.
  ///
  /// In en, this message translates to:
  /// **'Create your tutor profile, then add and follow your apprentices. PIN optional.'**
  String get modeClassInfo;

  /// No description provided for @modeFamilyShort.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get modeFamilyShort;

  /// No description provided for @modeSoloShort.
  ///
  /// In en, this message translates to:
  /// **'Independent'**
  String get modeSoloShort;

  /// No description provided for @modeClassShort.
  ///
  /// In en, this message translates to:
  /// **'Classroom'**
  String get modeClassShort;

  /// No description provided for @onboardingChangeLater.
  ///
  /// In en, this message translates to:
  /// **'You can change the mode later in Settings.'**
  String get onboardingChangeLater;

  /// No description provided for @soloSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get soloSetupTitle;

  /// No description provided for @tutorSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Your tutor profile'**
  String get tutorSetupTitle;

  /// No description provided for @setupBand13to14.
  ///
  /// In en, this message translates to:
  /// **'13–14 years'**
  String get setupBand13to14;

  /// No description provided for @setupBand15to18.
  ///
  /// In en, this message translates to:
  /// **'15–18 years'**
  String get setupBand15to18;

  /// No description provided for @setupStart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get setupStart;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @usageMode.
  ///
  /// In en, this message translates to:
  /// **'Usage mode'**
  String get usageMode;

  /// No description provided for @pinProtectTitle.
  ///
  /// In en, this message translates to:
  /// **'Protect with a PIN'**
  String get pinProtectTitle;

  /// No description provided for @pinProtectInfo.
  ///
  /// In en, this message translates to:
  /// **'Without a PIN, anyone using this device can open Settings. A PIN is also needed for encrypted backups.'**
  String get pinProtectInfo;

  /// No description provided for @pinProtectAction.
  ///
  /// In en, this message translates to:
  /// **'Create a PIN'**
  String get pinProtectAction;

  /// No description provided for @pinProtectDone.
  ///
  /// In en, this message translates to:
  /// **'Settings are protected by a PIN.'**
  String get pinProtectDone;

  /// No description provided for @backupNeedsPin.
  ///
  /// In en, this message translates to:
  /// **'Create a PIN first in Settings: it encrypts the backup.'**
  String get backupNeedsPin;

  /// No description provided for @classEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter the PIN to open the class'**
  String get classEnterPin;

  /// No description provided for @classTitle.
  ///
  /// In en, this message translates to:
  /// **'My class'**
  String get classTitle;

  /// No description provided for @classGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Class goal this week'**
  String get classGoalTitle;

  /// No description provided for @classGoalProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {goal} activities completed together'**
  String classGoalProgress(int done, int goal);

  /// No description provided for @classGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Class goal reached!'**
  String get classGoalReached;

  /// No description provided for @classAddApprentice.
  ///
  /// In en, this message translates to:
  /// **'Add an apprentice'**
  String get classAddApprentice;

  /// No description provided for @classAssignAll.
  ///
  /// In en, this message translates to:
  /// **'To work on: whole class'**
  String get classAssignAll;

  /// No description provided for @classNoApprentices.
  ///
  /// In en, this message translates to:
  /// **'No apprentices yet. Add your first one with the button above.'**
  String get classNoApprentices;

  /// No description provided for @classLevel.
  ///
  /// In en, this message translates to:
  /// **'{band} · Now: {concept}'**
  String classLevel(String band, String concept);

  /// No description provided for @classLevelDone.
  ///
  /// In en, this message translates to:
  /// **'{band} · Path completed'**
  String classLevelDone(String band);

  /// No description provided for @classMastery.
  ///
  /// In en, this message translates to:
  /// **'Overall mastery: {pct} %'**
  String classMastery(int pct);

  /// No description provided for @classStreak.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{No streak yet} =1{Streak: 1 day} other{Streak: {days} days}}'**
  String classStreak(int days);

  /// No description provided for @classLastNever.
  ///
  /// In en, this message translates to:
  /// **'No session yet'**
  String get classLastNever;

  /// No description provided for @classLastToday.
  ///
  /// In en, this message translates to:
  /// **'Last session: today'**
  String get classLastToday;

  /// No description provided for @classLastYesterday.
  ///
  /// In en, this message translates to:
  /// **'Last session: yesterday'**
  String get classLastYesterday;

  /// No description provided for @classLastDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'Last session: {days} days ago'**
  String classLastDaysAgo(int days);

  /// No description provided for @classErrors.
  ///
  /// In en, this message translates to:
  /// **'Frequent errors: {list}'**
  String classErrors(String list);

  /// No description provided for @classNoErrors.
  ///
  /// In en, this message translates to:
  /// **'No frequent errors'**
  String get classNoErrors;

  /// No description provided for @classAssigned.
  ///
  /// In en, this message translates to:
  /// **'To work on'**
  String get classAssigned;

  /// No description provided for @classAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get classAssign;

  /// No description provided for @classKudos.
  ///
  /// In en, this message translates to:
  /// **'Kudos'**
  String get classKudos;

  /// No description provided for @classAssignTitle.
  ///
  /// In en, this message translates to:
  /// **'To work on: {name}'**
  String classAssignTitle(String name);

  /// No description provided for @classAssignInfo.
  ///
  /// In en, this message translates to:
  /// **'Pick up to 3 concepts. They are pinned at the top of the path.'**
  String get classAssignInfo;

  /// No description provided for @classAssignInfoAll.
  ///
  /// In en, this message translates to:
  /// **'Each apprentice only receives the concepts of their own path.'**
  String get classAssignInfoAll;

  /// No description provided for @classAssignCount.
  ///
  /// In en, this message translates to:
  /// **'{count} / 3 selected'**
  String classAssignCount(int count);

  /// No description provided for @classAssignDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No apprentice has these concepts in their path} =1{Assigned to 1 apprentice} other{Assigned to {count} apprentices}}'**
  String classAssignDone(int count);

  /// No description provided for @classKudosTitle.
  ///
  /// In en, this message translates to:
  /// **'Kudos for {name}'**
  String classKudosTitle(String name);

  /// No description provided for @homeAssigned.
  ///
  /// In en, this message translates to:
  /// **'To work on (from your tutor)'**
  String get homeAssigned;

  /// No description provided for @homeAssignedDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get homeAssignedDone;

  /// No description provided for @shareProgress.
  ///
  /// In en, this message translates to:
  /// **'Share my progress'**
  String get shareProgress;

  /// No description provided for @shareInfo.
  ///
  /// In en, this message translates to:
  /// **'Creates a small encrypted file for your tutor: mastery per concept, homework, streak and frequent errors. No answers, no personal details.'**
  String get shareInfo;

  /// No description provided for @shareChooseCode.
  ///
  /// In en, this message translates to:
  /// **'Choose a 4-digit sharing code'**
  String get shareChooseCode;

  /// No description provided for @shareConfirmCode.
  ///
  /// In en, this message translates to:
  /// **'Confirm the sharing code'**
  String get shareConfirmCode;

  /// No description provided for @shareCodeMismatch.
  ///
  /// In en, this message translates to:
  /// **'The codes do not match. Try again.'**
  String get shareCodeMismatch;

  /// No description provided for @shareCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Give this code to your tutor out loud, never inside the file.'**
  String get shareCodeHint;

  /// No description provided for @shareDone.
  ///
  /// In en, this message translates to:
  /// **'Summary created: {file}. Send this file to your tutor and tell them the code.'**
  String shareDone(String file);

  /// No description provided for @classRemoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Followed remotely'**
  String get classRemoteTitle;

  /// No description provided for @classRemoteImport.
  ///
  /// In en, this message translates to:
  /// **'Import a .omniprogress file'**
  String get classRemoteImport;

  /// No description provided for @classRemoteEmpty.
  ///
  /// In en, this message translates to:
  /// **'No summary imported yet.'**
  String get classRemoteEmpty;

  /// No description provided for @classRemoteExported.
  ///
  /// In en, this message translates to:
  /// **'Summary of {date}'**
  String classRemoteExported(DateTime date);

  /// No description provided for @classRemoteHomework.
  ///
  /// In en, this message translates to:
  /// **'Homework done: {done} / {total}'**
  String classRemoteHomework(int done, int total);

  /// No description provided for @classRemoteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get classRemoteRemove;

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Import a progress summary'**
  String get importTitle;

  /// No description provided for @importInfo.
  ///
  /// In en, this message translates to:
  /// **'Copy the .omniprogress file received from the student into this folder, tap it, then enter the code they told you.'**
  String get importInfo;

  /// No description provided for @importNoFiles.
  ///
  /// In en, this message translates to:
  /// **'No .omniprogress file in the folder.'**
  String get importNoFiles;

  /// No description provided for @importEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the student\'s sharing code'**
  String get importEnterCode;

  /// No description provided for @importAdded.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s progress added to your class'**
  String importAdded(String name);

  /// No description provided for @importUpdated.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s progress updated'**
  String importUpdated(String name);

  /// No description provided for @importOutdated.
  ///
  /// In en, this message translates to:
  /// **'This summary of {name} is older than the one already imported: ignored.'**
  String importOutdated(String name);

  /// No description provided for @importWrongCode.
  ///
  /// In en, this message translates to:
  /// **'Wrong code or damaged file.'**
  String get importWrongCode;

  /// No description provided for @importInvalid.
  ///
  /// In en, this message translates to:
  /// **'This file is not a readable progress summary.'**
  String get importInvalid;

  /// No description provided for @importOpen.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importOpen;

  /// No description provided for @homeYouAreHere.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get homeYouAreHere;

  /// No description provided for @homeAssignedBadge.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get homeAssignedBadge;

  /// No description provided for @homeMasteredBadge.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get homeMasteredBadge;

  /// No description provided for @homePathSummary.
  ///
  /// In en, this message translates to:
  /// **'{done, plural, =1{1 of {total} concepts mastered} other{{done} of {total} concepts mastered}}'**
  String homePathSummary(int done, int total);

  /// No description provided for @ssRelationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose the sign:'**
  String get ssRelationPrompt;

  /// No description provided for @ssRelLess.
  ///
  /// In en, this message translates to:
  /// **'less than'**
  String get ssRelLess;

  /// No description provided for @ssRelLessOrEqual.
  ///
  /// In en, this message translates to:
  /// **'less than or equal to'**
  String get ssRelLessOrEqual;

  /// No description provided for @ssRelGreater.
  ///
  /// In en, this message translates to:
  /// **'greater than'**
  String get ssRelGreater;

  /// No description provided for @ssRelGreaterOrEqual.
  ///
  /// In en, this message translates to:
  /// **'greater than or equal to'**
  String get ssRelGreaterOrEqual;

  /// No description provided for @ssFbNoFlip.
  ///
  /// In en, this message translates to:
  /// **'You multiplied or divided by a negative number: the inequality sign must flip.'**
  String get ssFbNoFlip;

  /// No description provided for @ssFbWrongRelation.
  ///
  /// In en, this message translates to:
  /// **'The number is right. Check the inequality sign.'**
  String get ssFbWrongRelation;

  /// No description provided for @nrYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get nrYourAnswer;

  /// No description provided for @nrCoefficientSlot.
  ///
  /// In en, this message translates to:
  /// **'Number in front'**
  String get nrCoefficientSlot;

  /// No description provided for @nrRadicandSlot.
  ///
  /// In en, this message translates to:
  /// **'Number under the root'**
  String get nrRadicandSlot;

  /// No description provided for @nrChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose one answer.'**
  String get nrChoose;

  /// No description provided for @nrChoiceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Answer {letter}: {value}'**
  String nrChoiceSemantics(String letter, String value);

  /// No description provided for @nrPiSpoken.
  ///
  /// In en, this message translates to:
  /// **'{coefficient} times pi'**
  String nrPiSpoken(String coefficient);

  /// No description provided for @nrSqrtSpoken.
  ///
  /// In en, this message translates to:
  /// **'{coefficient} times the square root of {radicand}'**
  String nrSqrtSpoken(String coefficient, String radicand);

  /// No description provided for @nrFbStepCompleted.
  ///
  /// In en, this message translates to:
  /// **'Right! On to the next question.'**
  String get nrFbStepCompleted;

  /// No description provided for @nrFbSolved.
  ///
  /// In en, this message translates to:
  /// **'Correct: {answer}.'**
  String nrFbSolved(String answer);

  /// No description provided for @nrFbIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Complete your answer first.'**
  String get nrFbIncomplete;

  /// No description provided for @nrFbKnownError.
  ///
  /// In en, this message translates to:
  /// **'Not quite: this answer comes from a common mistake. Look at your method again.'**
  String get nrFbKnownError;

  /// No description provided for @nrFbWrong.
  ///
  /// In en, this message translates to:
  /// **'Not quite. Check your calculation.'**
  String get nrFbWrong;

  /// No description provided for @nrNotToScale.
  ///
  /// In en, this message translates to:
  /// **'Figure not drawn to scale.'**
  String get nrNotToScale;

  /// No description provided for @pilotNotice.
  ///
  /// In en, this message translates to:
  /// **'Pilot version: content checked by the team, teacher review in progress. Please tell us about any mistake.'**
  String get pilotNotice;

  /// No description provided for @feedbackPrompt.
  ///
  /// In en, this message translates to:
  /// **'Your feedback'**
  String get feedbackPrompt;

  /// No description provided for @feedbackUnderstood.
  ///
  /// In en, this message translates to:
  /// **'I understood'**
  String get feedbackUnderstood;

  /// No description provided for @feedbackNotUnderstood.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t understand'**
  String get feedbackNotUnderstood;

  /// No description provided for @feedbackErrorSuspected.
  ///
  /// In en, this message translates to:
  /// **'I think there\'s a mistake'**
  String get feedbackErrorSuspected;

  /// No description provided for @feedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks, noted.'**
  String get feedbackThanks;

  /// No description provided for @feedbackAddComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment'**
  String get feedbackAddComment;

  /// No description provided for @feedbackCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Optional, for adults only'**
  String get feedbackCommentHint;

  /// No description provided for @feedbackSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get feedbackSave;

  /// No description provided for @feedbackExport.
  ///
  /// In en, this message translates to:
  /// **'Export the feedback summary'**
  String get feedbackExport;

  /// No description provided for @feedbackExportInfo.
  ///
  /// In en, this message translates to:
  /// **'Anonymous summary of the \"I understood / I didn\'t understand / mistake\" buttons, to send to the team. No first names.'**
  String get feedbackExportInfo;

  /// No description provided for @feedbackExportDone.
  ///
  /// In en, this message translates to:
  /// **'Summary saved: {file}'**
  String feedbackExportDone(String file);

  /// No description provided for @fxTopShort.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get fxTopShort;

  /// No description provided for @fxBottomShort.
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get fxBottomShort;

  /// No description provided for @learningTrack.
  ///
  /// In en, this message translates to:
  /// **'Learning path'**
  String get learningTrack;

  /// No description provided for @trackCore.
  ///
  /// In en, this message translates to:
  /// **'Main path'**
  String get trackCore;

  /// No description provided for @trackAsvab.
  ///
  /// In en, this message translates to:
  /// **'ASVAB math'**
  String get trackAsvab;

  /// No description provided for @trackAfct.
  ///
  /// In en, this message translates to:
  /// **'AFCT (GT score)'**
  String get trackAfct;

  /// No description provided for @trackDedicatedInfo.
  ///
  /// In en, this message translates to:
  /// **'In English. Practice only: this is not an official ASVAB or AFCT product, and scores are practice estimates.'**
  String get trackDedicatedInfo;

  /// No description provided for @mockTests.
  ///
  /// In en, this message translates to:
  /// **'Practice tests'**
  String get mockTests;

  /// No description provided for @mockTestsIntro.
  ///
  /// In en, this message translates to:
  /// **'Original questions in the style of the ASVAB math subtests. Not real ASVAB questions.'**
  String get mockTestsIntro;

  /// No description provided for @mockDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is a practice estimate, not an official ASVAB or AFQT score.'**
  String get mockDisclaimer;

  /// No description provided for @mockSubtestAr.
  ///
  /// In en, this message translates to:
  /// **'Arithmetic Reasoning (AR)'**
  String get mockSubtestAr;

  /// No description provided for @mockSubtestMk.
  ///
  /// In en, this message translates to:
  /// **'Mathematics Knowledge (MK)'**
  String get mockSubtestMk;

  /// No description provided for @mockSubtestInfo.
  ///
  /// In en, this message translates to:
  /// **'{count} questions · {minutes} min when timed'**
  String mockSubtestInfo(int count, int minutes);

  /// No description provided for @mockForm.
  ///
  /// In en, this message translates to:
  /// **'Form {form}'**
  String mockForm(String form);

  /// No description provided for @mockStartTimed.
  ///
  /// In en, this message translates to:
  /// **'Timed'**
  String get mockStartTimed;

  /// No description provided for @mockStartPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice (untimed)'**
  String get mockStartPractice;

  /// No description provided for @mockLastScore.
  ///
  /// In en, this message translates to:
  /// **'Last result: {correct}/{total}'**
  String mockLastScore(int correct, int total);

  /// No description provided for @mockNoForms.
  ///
  /// In en, this message translates to:
  /// **'No practice test is available yet.'**
  String get mockNoForms;

  /// No description provided for @mockQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question {index} of {total}'**
  String mockQuestion(int index, int total);

  /// No description provided for @mockTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left: {time}'**
  String mockTimeLeft(String time);

  /// No description provided for @mockAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get mockAnswer;

  /// No description provided for @mockNext.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get mockNext;

  /// No description provided for @mockSeeResults.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get mockSeeResults;

  /// No description provided for @mockCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct.'**
  String get mockCorrect;

  /// No description provided for @mockIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Not quite. The correct answer is:'**
  String get mockIncorrect;

  /// No description provided for @mockTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Time is up. Unanswered questions count as missed.'**
  String get mockTimeUp;

  /// No description provided for @mockLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave the test?'**
  String get mockLeaveTitle;

  /// No description provided for @mockLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'This test will not be scored.'**
  String get mockLeaveBody;

  /// No description provided for @mockLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get mockLeave;

  /// No description provided for @mockStay.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get mockStay;

  /// No description provided for @mockResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get mockResults;

  /// No description provided for @mockScore.
  ///
  /// In en, this message translates to:
  /// **'Practice score: {correct}/{total} ({percent}%)'**
  String mockScore(int correct, int total, int percent);

  /// No description provided for @mockUnanswered.
  ///
  /// In en, this message translates to:
  /// **'Unanswered: {count}'**
  String mockUnanswered(int count);

  /// No description provided for @mockTimeUsed.
  ///
  /// In en, this message translates to:
  /// **'Time used: {time}'**
  String mockTimeUsed(String time);

  /// No description provided for @mockFrequentErrors.
  ///
  /// In en, this message translates to:
  /// **'Frequent mistakes'**
  String get mockFrequentErrors;

  /// No description provided for @mockConceptsToReview.
  ///
  /// In en, this message translates to:
  /// **'Concepts to review in your path'**
  String get mockConceptsToReview;

  /// No description provided for @mockNoMistakes.
  ///
  /// In en, this message translates to:
  /// **'No mistakes. Well done!'**
  String get mockNoMistakes;

  /// No description provided for @mockErrorCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time} other{{count} times}}'**
  String mockErrorCount(int count);

  /// No description provided for @mockBack.
  ///
  /// In en, this message translates to:
  /// **'Back to practice tests'**
  String get mockBack;

  /// No description provided for @mockDisclaimerGt.
  ///
  /// In en, this message translates to:
  /// **'This is a practice estimate, not an official ASVAB, AFCT, AFQT or GT score.'**
  String get mockDisclaimerGt;

  /// No description provided for @gtTitle.
  ///
  /// In en, this message translates to:
  /// **'GT score (Army)'**
  String get gtTitle;

  /// No description provided for @gtExplain.
  ///
  /// In en, this message translates to:
  /// **'GT combines two parts of the test:'**
  String get gtExplain;

  /// No description provided for @gtPartVe.
  ///
  /// In en, this message translates to:
  /// **'VE (verbal: Word Knowledge + Paragraph Comprehension): coming with the reading module.'**
  String get gtPartVe;

  /// No description provided for @gtPartAr.
  ///
  /// In en, this message translates to:
  /// **'AR (Arithmetic Reasoning): you can practice it here.'**
  String get gtPartAr;

  /// No description provided for @gtNoNumber.
  ///
  /// In en, this message translates to:
  /// **'The app does not compute a GT score.'**
  String get gtNoNumber;

  /// No description provided for @gtOfficialSource.
  ///
  /// In en, this message translates to:
  /// **'Your official GT score comes from your ASVAB or AFCT results. Ask your Education Center or recruiter.'**
  String get gtOfficialSource;

  /// No description provided for @gtArEstimate.
  ///
  /// In en, this message translates to:
  /// **'Your AR practice estimate: {correct}/{total} ({percent}%)'**
  String gtArEstimate(int correct, int total, int percent);

  /// No description provided for @gtArNone.
  ///
  /// In en, this message translates to:
  /// **'Take an AR practice test to see your estimate.'**
  String get gtArNone;

  /// No description provided for @gtToWorkOn.
  ///
  /// In en, this message translates to:
  /// **'To work on: {concepts}'**
  String gtToWorkOn(String concepts);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
