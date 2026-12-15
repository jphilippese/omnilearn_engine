import 'package:intl/intl.dart' as intl;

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

  @override
  String get fmPromptRepresent =>
      'Cut the shape into equal parts and color this fraction.';

  @override
  String get fmPromptEquivalent => 'Build a fraction equal to the model.';

  @override
  String fmPromptEquivalentParts(int parts) {
    return 'Build a fraction equal to the model, using $parts equal parts.';
  }

  @override
  String get fmPromptAdd => 'Build the result of the addition.';

  @override
  String fmParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parts',
      one: '1 part',
    );
    return '$_temp0';
  }

  @override
  String get fmMoreParts => 'More parts';

  @override
  String get fmFewerParts => 'Fewer parts';

  @override
  String get fmOverlay => 'Overlay the model';

  @override
  String get fmClear => 'Clear';

  @override
  String get fmCheck => 'Check';

  @override
  String fmModelSemantics(int shaded, int parts) {
    return '$shaded of $parts parts colored';
  }

  @override
  String get fmCorrect => 'Well done! That\'s right.';

  @override
  String get fmEmpty => 'Color some parts first.';

  @override
  String fmWrongDenominator(int parts) {
    return 'The amount is right, but cut the shape into $parts parts.';
  }

  @override
  String get fmAddNumDen =>
      'Careful: we don\'t add the denominators! Cut both fractions into parts of the same size first, then count the parts.';

  @override
  String get fmTooMuch => 'Too much is colored. Compare with the model.';

  @override
  String get fmTooLittle => 'Not enough is colored. Compare with the model.';

  @override
  String get kpBackspace => 'Delete';

  @override
  String get kpClear => 'Clear all';

  @override
  String get kpFraction => 'Fraction bar';

  @override
  String get kpSign => 'Change sign';

  @override
  String get kpDecimal => 'Decimal point';

  @override
  String ssPrompt(String variable) {
    return 'Solve for $variable, one step at a time.';
  }

  @override
  String ssStepLabel(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get ssChooseOperation => 'Build the operation to apply to both sides:';

  @override
  String get ssOperatorAdd => 'Add';

  @override
  String get ssOperatorSubtract => 'Subtract';

  @override
  String get ssOperatorMultiply => 'Multiply';

  @override
  String get ssOperatorDivide => 'Divide';

  @override
  String get ssApply => 'Apply to both sides';

  @override
  String ssAppliedOperation(String operation) {
    return 'Both sides: $operation';
  }

  @override
  String get ssComputeResult => 'Compute the new right-hand side:';

  @override
  String get ssCheck => 'Check';

  @override
  String get ssHint => 'Hint';

  @override
  String ssHintLevel(int level, int max) {
    return 'Hint $level/$max';
  }

  @override
  String ssHintOp1(String variable) {
    return 'Look at what is done to $variable. Which operation would undo it?';
  }

  @override
  String ssHintOp2(String term) {
    return 'To undo \"$term\", use the inverse operation.';
  }

  @override
  String ssHintOp3(String operation) {
    return 'Apply \"$operation\" to both sides.';
  }

  @override
  String get ssHintRes1 => 'Apply the same operation to the right-hand side.';

  @override
  String ssHintRes2(String expression) {
    return 'Compute $expression.';
  }

  @override
  String ssHintRes3(String expression, String result) {
    return '$expression = $result';
  }

  @override
  String get ssFbOperationAccepted => 'Good choice! Now compute the result.';

  @override
  String get ssFbStepCompleted => 'Correct! On to the next step.';

  @override
  String ssFbSolved(String solution) {
    return 'Solved: $solution';
  }

  @override
  String get ssFbIncomplete => 'Complete the block before checking.';

  @override
  String get ssFbInverse =>
      'That repeats the operation instead of undoing it. Use the inverse operation.';

  @override
  String get ssFbWrongOperand =>
      'Right kind of operation, but check the number.';

  @override
  String ssFbNotStrategic(String variable) {
    return 'That\'s allowed, but it doesn\'t isolate $variable yet. What should be undone first?';
  }

  @override
  String get ssFbZero => 'You can\'t multiply or divide both sides by 0.';

  @override
  String get ssFbOneSide =>
      'Whatever you do to one side, do it to the other side too!';

  @override
  String ssFbDivideAsSubtract(String variable) {
    return 'The number multiplies $variable: divide by it, don\'t subtract it.';
  }

  @override
  String get ssFbWrongResult => 'Check your calculation.';

  @override
  String daPrompt(String start, String target) {
    return 'Convert $start into $target: drag the conversion factors into the chain.';
  }

  @override
  String daSigFigsRequired(int count) {
    return 'Give the answer with $count significant figures.';
  }

  @override
  String get daDropHere => 'Drop a factor here';

  @override
  String daRemainingUnits(String units) {
    return 'Remaining units: $units';
  }

  @override
  String get daTray => 'Conversion factors';

  @override
  String get daTapToAdd => 'Tap to add to the chain';

  @override
  String get daFlip => 'Flip the factor';

  @override
  String get daRemove => 'Remove the factor';

  @override
  String get daCheckUnits => 'Check the units';

  @override
  String get daComputeValue => 'The units are right. Now compute the value:';

  @override
  String get daEditChain => 'Edit the chain';

  @override
  String get daFbInverted =>
      'This factor is upside down: its units don\'t cancel. Flip it!';

  @override
  String get daFbUnrelated =>
      'This factor doesn\'t cancel any unit. Is it useful here?';

  @override
  String get daFbEmpty => 'Add at least one conversion factor.';

  @override
  String daFbUnitsMismatch(String target) {
    return 'The remaining units are not $target yet. Which unit still has to cancel?';
  }

  @override
  String get daFbUnitsOk => 'Well done, the units cancel correctly!';

  @override
  String get daFbWrongValue =>
      'The value is not right. Multiply the numerators, then divide by the denominators.';

  @override
  String daFbWrongSigFigs(int count) {
    return 'Right value, but round it to $count significant figures.';
  }

  @override
  String get daFbCorrect => 'Excellent! Conversion complete.';

  @override
  String sessionWarmUpTitle(int position, int total) {
    return 'Warm-up $position/$total';
  }

  @override
  String sessionPracticeTitle(int position, int total) {
    return 'Activity $position/$total';
  }

  @override
  String get sessionNext => 'Next';

  @override
  String get sessionFinish => 'Finish';

  @override
  String get sessionDone => 'Session complete! Great work.';

  @override
  String get sessionBackHome => 'Back to my home';

  @override
  String get sessionTimeUp =>
      'That\'s all the screen time for today. Your progress is saved: see you tomorrow!';

  @override
  String get sessionWarmUpExpired =>
      '60 seconds are up for this review. We\'ll see it again soon.';

  @override
  String get sessionLoadError => 'This activity can\'t be opened.';

  @override
  String get homeResume => 'Resume where I left off';

  @override
  String homeWarmUp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Warm-up: $count quick reviews',
      one: 'Warm-up: 1 quick review',
    );
    return '$_temp0';
  }

  @override
  String homeTimeLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes left today',
      one: '1 minute left today',
    );
    return '$_temp0';
  }

  @override
  String get homeTimeUp => 'Screen time is over for today. See you tomorrow!';

  @override
  String get homePath => 'My path';

  @override
  String homeMastery(int percent) {
    return 'Mastery: $percent %';
  }

  @override
  String homeRecommendedFirst(String concepts) {
    return 'Recommended first: $concepts';
  }

  @override
  String get readAloud => 'Listen';

  @override
  String get readAloudUnavailable =>
      'No offline voice is installed for this language on this device.';

  @override
  String get tutorGuideSection => 'Guide a younger learner';

  @override
  String tutorGuideOne(String name) {
    return 'Guide $name';
  }

  @override
  String get tutorNoTutees => 'No learner is linked to you yet. Ask a parent.';

  @override
  String tutorSessionBanner(String name) {
    return 'Tutored session: $name works, you guide.';
  }

  @override
  String get tutorPanel => 'Tutor notes';

  @override
  String tutorExpectedAnswer(String answer) {
    return 'Expected answer: $answer';
  }

  @override
  String tutorExpectedStep(String step) {
    return 'Expected move: $step';
  }

  @override
  String get tutorNoError =>
      'No typical error detected yet. Let them try before helping.';

  @override
  String tutorDetectedError(String description) {
    return 'Detected error: $description';
  }

  @override
  String tutorAsk(String question) {
    return 'Ask: $question';
  }

  @override
  String get tutorHints => 'Hints to give one at a time:';

  @override
  String tutorTuteeTimeUp(String name) {
    return '$name has used today\'s screen time.';
  }

  @override
  String get earlyActivities => 'Let\'s play together';

  @override
  String get earlyWithAdult => 'Play with an adult nearby.';

  @override
  String get earlyCount => 'Count';

  @override
  String get earlyCompare => 'Compare';

  @override
  String get earlySort => 'Sort';

  @override
  String get earlyCountPrompt =>
      'How many are there? Count them with your finger.';

  @override
  String get earlyCompareMore =>
      'Where are there more? Touch the group, or say the same.';

  @override
  String get earlyCompareFewer =>
      'Where are there fewer? Touch the group, or say the same.';

  @override
  String get earlySame => 'The same!';

  @override
  String get earlySortSize =>
      'Put the small ones in the small basket and the big ones in the big basket.';

  @override
  String get earlySortColor =>
      'Put the red ones in the red basket and the blue ones in the blue basket.';

  @override
  String get earlySortPickFirst => 'Touch an object first, then a basket.';

  @override
  String get earlyBasketSmall => 'Small';

  @override
  String get earlyBasketBig => 'Big';

  @override
  String get earlyBasketRed => 'Red';

  @override
  String get earlyBasketBlue => 'Blue';

  @override
  String get earlyWellDone => 'Well done!';

  @override
  String get earlyTryAgain => 'Almost! Try again.';

  @override
  String get earlyAgain => 'Again!';

  @override
  String get earlySessionOver =>
      'That\'s all for today. Well done for playing!';

  @override
  String sessionPlacementTitle(int position, int total) {
    return 'Where to start? $position/$total';
  }

  @override
  String get assessmentNoHints => 'Quick check: no hints, do your best!';

  @override
  String get assessmentRecall => 'Do you still remember? No hints.';

  @override
  String get assessmentSkip => 'Skip to the next one';

  @override
  String get homePlacement => 'Start with a short quiz to find your level';

  @override
  String get homePlacementSkipInfo =>
      'You can also choose a topic directly below.';

  @override
  String get progressOpen => 'View progress';

  @override
  String progressTitle(String name) {
    return '$name\'s progress';
  }

  @override
  String get progressLocalOnly => 'Calculated on this device only.';

  @override
  String progressScreenTime(int minutes) {
    return 'Screen time, last 7 days: $minutes min';
  }

  @override
  String get progressMastery => 'Mastery along the path';

  @override
  String progressMasteryDetail(int procedural, int conceptual) {
    return 'Procedural $procedural % · Conceptual $conceptual %';
  }

  @override
  String get progressMisconceptions => 'Most frequent typical errors';

  @override
  String progressMisconceptionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'once',
    );
    return '$_temp0';
  }

  @override
  String progressRemediation(String concept) {
    return 'Suggested review: $concept';
  }

  @override
  String get progressNoMisconception => 'No typical error detected yet.';

  @override
  String get progressTests => 'Before / after tests';

  @override
  String progressTestRow(String pre, String post, String gain) {
    return 'Before $pre · After $post · Gain $gain';
  }

  @override
  String get progressMastered => 'Mastery confirmed';

  @override
  String progressTutored(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answers',
      one: '1 answer',
    );
    return 'Tutored sessions: $_temp0, $minutes min';
  }

  @override
  String get progressEarly =>
      'Early years activities record no data: nothing to show here.';

  @override
  String get progressNoData => 'No activity yet.';

  @override
  String fxPromptRebuild(String target, String name) {
    return 'Build the formula for $target ($name).';
  }

  @override
  String fxPromptIsolate(String target) {
    return 'Isolate $target in the given formula.';
  }

  @override
  String get fxGiven => 'Given formula:';

  @override
  String get fxTop => 'Top (numerator)';

  @override
  String get fxBottom => 'Bottom (denominator)';

  @override
  String get fxEmptySide => 'Nothing here yet';

  @override
  String get fxTiles => 'Quantities';

  @override
  String fxAddTop(String symbol) {
    return 'Put $symbol on top';
  }

  @override
  String fxAddBottom(String symbol) {
    return 'Put $symbol at the bottom';
  }

  @override
  String get fxPower => 'Change the power';

  @override
  String get fxMove => 'Move to the other side';

  @override
  String get fxRemove => 'Remove';

  @override
  String get fxCheck => 'Check';

  @override
  String fxHint1(String target) {
    return 'When $target gets bigger, which quantities get bigger too? They go on top.';
  }

  @override
  String fxHint2(String top) {
    return 'On top: $top.';
  }

  @override
  String fxHint3(String formula) {
    return 'The formula is $formula.';
  }

  @override
  String get fxEmpty => 'Place some quantities first.';

  @override
  String get fxInverted =>
      'It is upside down: what is on top should be at the bottom.';

  @override
  String get fxMissing => 'A quantity is missing.';

  @override
  String get fxExtra => 'One quantity is not needed.';

  @override
  String get fxWrongPlacement =>
      'Right quantities, but one is in the wrong place or has the wrong power.';

  @override
  String fxCorrect(String formula) {
    return 'Well done! $formula';
  }

  @override
  String get dbPrompt => 'Balance the equation: adjust the coefficients.';

  @override
  String get dbReactants => 'Reactants';

  @override
  String get dbProducts => 'Products';

  @override
  String dbIncrease(String formula) {
    return 'More $formula';
  }

  @override
  String dbDecrease(String formula) {
    return 'Less $formula';
  }

  @override
  String dbSubscriptLabel(int n, String formula) {
    return 'subscript $n in $formula';
  }

  @override
  String get dbAtomCount => 'Atom count';

  @override
  String get dbLeft => 'Left';

  @override
  String get dbRight => 'Right';

  @override
  String dbElementRow(String element, int left, int right) {
    return '$element: $left on the left, $right on the right';
  }

  @override
  String get dbBalanceTilted => 'The balance is tilted.';

  @override
  String get dbBalanceLevel => 'The balance is level.';

  @override
  String get dbCheck => 'Check';

  @override
  String get dbUnbalanced => 'Not balanced yet: look at the red rows.';

  @override
  String get dbNotLowest =>
      'Balanced, but every coefficient can be divided by the same number.';

  @override
  String get dbChangeSubscript =>
      'The small numbers belong to the substance: changing them makes a different substance. Change the coefficient in front instead.';

  @override
  String dbCorrect(String equation) {
    return 'Balanced! $equation';
  }

  @override
  String get dbHint1 =>
      'Count each element on both sides. Start with the element that appears in the fewest substances.';

  @override
  String dbHint2(String element, int left, int right) {
    return 'Look at $element: $left on the left, $right on the right.';
  }

  @override
  String get dbHint2Done =>
      'Every element is balanced: can the coefficients be smaller?';

  @override
  String dbHint3(String coefficients) {
    return 'The coefficients are $coefficients.';
  }

  @override
  String get reviewPreview => 'Reviewer preview';

  @override
  String get reviewPreviewNotice =>
      'Development build only: every item can be played here, reviewed or not. Nothing is recorded.';

  @override
  String get reviewFounderChecked => 'checked by the founder';

  @override
  String get reviewExpertReviewed => 'reviewed by a teacher';

  @override
  String get reviewDraft => 'draft';

  @override
  String reviewExpected(String answer) {
    return 'Expected answer: $answer';
  }

  @override
  String get reviewContentLanguage => 'Content language';

  @override
  String get reviewRestart => 'Start again';

  @override
  String reviewSource(String license, String source) {
    return 'Licence $license · $source';
  }

  @override
  String reviewAttempt(String result) {
    return 'Last answer: $result';
  }

  @override
  String get reviewCorrect => 'correct';

  @override
  String get reviewWrong => 'wrong';

  @override
  String reviewLoadError(String error) {
    return 'This item cannot be loaded: $error';
  }

  @override
  String get fmShadeMore => 'Color one more part';

  @override
  String get fmShadeLess => 'Uncolor one part';

  @override
  String fmShaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parts colored',
      one: '1 part colored',
      zero: 'No part colored',
    );
    return '$_temp0';
  }

  @override
  String earlyObjectLabel(String size, String color, String shape) {
    return '$size $color $shape';
  }

  @override
  String get earlySmall => 'small';

  @override
  String get earlyBig => 'big';

  @override
  String get earlyRed => 'red';

  @override
  String get earlyBlue => 'blue';

  @override
  String get earlyApple => 'apple';

  @override
  String get earlyStar => 'star';

  @override
  String get earlyBlock => 'block';

  @override
  String get earlyLeftGroup => 'Left group';

  @override
  String get earlyRightGroup => 'Right group';

  @override
  String get earlyCountObjects => 'Objects to count';

  @override
  String get clubTitle => 'Family Club';

  @override
  String get clubChallengeTitle => 'This week\'s family challenge';

  @override
  String clubChallengeProgress(int progress, int goal) {
    return '$progress / $goal activities completed together';
  }

  @override
  String get clubChallengeReached =>
      'Challenge completed — well done, everyone!';

  @override
  String get clubWallTitle => 'Family achievements';

  @override
  String get clubWallEmpty => 'Achievements will appear here.';

  @override
  String clubMastered(String name, String concept) {
    return '$name mastered $concept';
  }

  @override
  String clubPostTest(String name, String concept) {
    return '$name passed the $concept test';
  }

  @override
  String clubStreak(String name, int days) {
    return '$name: $days-day streak';
  }

  @override
  String get clubFamilyGoal => 'The whole family reached the weekly challenge';

  @override
  String clubStreakBadge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days in a row',
      one: '1 day in a row',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String get clubSendKudos => 'Send kudos';

  @override
  String clubKudosTo(String name) {
    return 'Kudos for $name';
  }

  @override
  String get clubKudosFrom => 'Who is sending it?';

  @override
  String get clubKudosPick => 'Choose an encouragement';

  @override
  String clubKudosSent(String name) {
    return 'Kudos sent to $name!';
  }

  @override
  String get kudosWellDone => 'Well done!';

  @override
  String get kudosKeepGoing => 'Keep going!';

  @override
  String get kudosProudOfYou => 'So proud of you!';

  @override
  String get kudosGreatTeamwork => 'Great teamwork!';

  @override
  String get kudosNiceStreak => 'What a streak!';

  @override
  String get kudosYouCanDoIt => 'You can do it!';

  @override
  String get kudosReceivedTitle => 'Kudos for you';

  @override
  String kudosReceivedFrom(String name, String message) {
    return '$name: $message';
  }

  @override
  String get kudosThanks => 'Thanks!';

  @override
  String get parentWeeklyGoal => 'Weekly family challenge';

  @override
  String parentWeeklyGoalValue(int goal) {
    return '$goal activities';
  }

  @override
  String get parentGoalLess => 'Lower the goal';

  @override
  String get parentGoalMore => 'Raise the goal';

  @override
  String get lessonTitle => 'Understand the concept';

  @override
  String get lessonKeyIdea => 'The key idea';

  @override
  String get lessonAnalogy => 'Picture it';

  @override
  String get lessonWorkedExample => 'Worked example';

  @override
  String get lessonPitfall => 'Trap to avoid';

  @override
  String lessonStepLabel(int number) {
    return 'Step $number';
  }

  @override
  String get lessonRevealStep => 'Show the next step';

  @override
  String get lessonNextCard => 'Next';

  @override
  String get lessonPreviousCard => 'Back';

  @override
  String lessonCardProgress(int current, int total) {
    return 'Card $current of $total';
  }

  @override
  String get lessonStartPractice => 'Start practising';

  @override
  String get lessonBackToExercise => 'Back to the exercise';

  @override
  String get lessonWrongWay => 'Don\'t do this';

  @override
  String get lessonRightWay => 'Do this instead';

  @override
  String get lessonUnavailable => 'No lesson for this concept yet.';

  @override
  String get lessonOpen => 'Lesson';

  @override
  String get lessonReview => 'Review the lesson';

  @override
  String get ageAdult => 'University / Adult';

  @override
  String get onboardingTitle => 'Welcome to OmniLearn';

  @override
  String get onboardingSubtitle => 'How will this device be used?';

  @override
  String get modeFamilyTitle => 'Family';

  @override
  String get modeFamilyInfo =>
      'A parent creates a 4-digit PIN, then the children\'s profiles.';

  @override
  String get modeSoloTitle => 'Independent learner (13+ / university)';

  @override
  String get modeSoloInfo =>
      'Create your own profile and start right away. No PIN needed: you can add one later in Settings.';

  @override
  String get modeClassTitle => 'Tutor / Classroom';

  @override
  String get modeClassInfo =>
      'Create your tutor profile, then add and follow your apprentices. PIN optional.';

  @override
  String get modeFamilyShort => 'Family';

  @override
  String get modeSoloShort => 'Independent';

  @override
  String get modeClassShort => 'Classroom';

  @override
  String get onboardingChangeLater =>
      'You can change the mode later in Settings.';

  @override
  String get soloSetupTitle => 'Your profile';

  @override
  String get tutorSetupTitle => 'Your tutor profile';

  @override
  String get setupBand13to14 => '13–14 years';

  @override
  String get setupBand15to18 => '15–18 years';

  @override
  String get setupStart => 'Let\'s go';

  @override
  String get settings => 'Settings';

  @override
  String get usageMode => 'Usage mode';

  @override
  String get pinProtectTitle => 'Protect with a PIN';

  @override
  String get pinProtectInfo =>
      'Without a PIN, anyone using this device can open Settings. A PIN is also needed for encrypted backups.';

  @override
  String get pinProtectAction => 'Create a PIN';

  @override
  String get pinProtectDone => 'Settings are protected by a PIN.';

  @override
  String get backupNeedsPin =>
      'Create a PIN first in Settings: it encrypts the backup.';

  @override
  String get classEnterPin => 'Enter the PIN to open the class';

  @override
  String get classTitle => 'My class';

  @override
  String get classGoalTitle => 'Class goal this week';

  @override
  String classGoalProgress(int done, int goal) {
    return '$done / $goal activities completed together';
  }

  @override
  String get classGoalReached => 'Class goal reached!';

  @override
  String get classAddApprentice => 'Add an apprentice';

  @override
  String get classAssignAll => 'To work on: whole class';

  @override
  String get classNoApprentices =>
      'No apprentices yet. Add your first one with the button above.';

  @override
  String classLevel(String band, String concept) {
    return '$band · Now: $concept';
  }

  @override
  String classLevelDone(String band) {
    return '$band · Path completed';
  }

  @override
  String classMastery(int pct) {
    return 'Overall mastery: $pct %';
  }

  @override
  String classStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Streak: $days days',
      one: 'Streak: 1 day',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String get classLastNever => 'No session yet';

  @override
  String get classLastToday => 'Last session: today';

  @override
  String get classLastYesterday => 'Last session: yesterday';

  @override
  String classLastDaysAgo(int days) {
    return 'Last session: $days days ago';
  }

  @override
  String classErrors(String list) {
    return 'Frequent errors: $list';
  }

  @override
  String get classNoErrors => 'No frequent errors';

  @override
  String get classAssigned => 'To work on';

  @override
  String get classAssign => 'Assign';

  @override
  String get classKudos => 'Kudos';

  @override
  String classAssignTitle(String name) {
    return 'To work on: $name';
  }

  @override
  String get classAssignInfo =>
      'Pick up to 3 concepts. They are pinned at the top of the path.';

  @override
  String get classAssignInfoAll =>
      'Each apprentice only receives the concepts of their own path.';

  @override
  String classAssignCount(int count) {
    return '$count / 3 selected';
  }

  @override
  String classAssignDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Assigned to $count apprentices',
      one: 'Assigned to 1 apprentice',
      zero: 'No apprentice has these concepts in their path',
    );
    return '$_temp0';
  }

  @override
  String classKudosTitle(String name) {
    return 'Kudos for $name';
  }

  @override
  String get homeAssigned => 'To work on (from your tutor)';

  @override
  String get homeAssignedDone => 'Done';

  @override
  String get shareProgress => 'Share my progress';

  @override
  String get shareInfo =>
      'Creates a small encrypted file for your tutor: mastery per concept, homework, streak and frequent errors. No answers, no personal details.';

  @override
  String get shareChooseCode => 'Choose a 4-digit sharing code';

  @override
  String get shareConfirmCode => 'Confirm the sharing code';

  @override
  String get shareCodeMismatch => 'The codes do not match. Try again.';

  @override
  String get shareCodeHint =>
      'Give this code to your tutor out loud, never inside the file.';

  @override
  String shareDone(String file) {
    return 'Summary created: $file. Send this file to your tutor and tell them the code.';
  }

  @override
  String get classRemoteTitle => 'Followed remotely';

  @override
  String get classRemoteImport => 'Import a .omniprogress file';

  @override
  String get classRemoteEmpty => 'No summary imported yet.';

  @override
  String classRemoteExported(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Summary of $dateString';
  }

  @override
  String classRemoteHomework(int done, int total) {
    return 'Homework done: $done / $total';
  }

  @override
  String get classRemoteRemove => 'Remove';

  @override
  String get importTitle => 'Import a progress summary';

  @override
  String get importInfo =>
      'Copy the .omniprogress file received from the student into this folder, tap it, then enter the code they told you.';

  @override
  String get importNoFiles => 'No .omniprogress file in the folder.';

  @override
  String get importEnterCode => 'Enter the student\'s sharing code';

  @override
  String importAdded(String name) {
    return '$name\'s progress added to your class';
  }

  @override
  String importUpdated(String name) {
    return '$name\'s progress updated';
  }

  @override
  String importOutdated(String name) {
    return 'This summary of $name is older than the one already imported: ignored.';
  }

  @override
  String get importWrongCode => 'Wrong code or damaged file.';

  @override
  String get importInvalid => 'This file is not a readable progress summary.';

  @override
  String get importOpen => 'Import';

  @override
  String get homeYouAreHere => 'You are here';

  @override
  String get homeAssignedBadge => 'Assigned';

  @override
  String get homeMasteredBadge => 'Mastered';

  @override
  String homePathSummary(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done of $total concepts mastered',
      one: '1 of $total concepts mastered',
    );
    return '$_temp0';
  }

  @override
  String get ssRelationPrompt => 'Choose the sign:';

  @override
  String get ssRelLess => 'less than';

  @override
  String get ssRelLessOrEqual => 'less than or equal to';

  @override
  String get ssRelGreater => 'greater than';

  @override
  String get ssRelGreaterOrEqual => 'greater than or equal to';

  @override
  String get ssFbNoFlip =>
      'You multiplied or divided by a negative number: the inequality sign must flip.';

  @override
  String get ssFbWrongRelation =>
      'The number is right. Check the inequality sign.';

  @override
  String get nrYourAnswer => 'Your answer';

  @override
  String get nrCoefficientSlot => 'Number in front';

  @override
  String get nrRadicandSlot => 'Number under the root';

  @override
  String get nrChoose => 'Choose one answer.';

  @override
  String nrChoiceSemantics(String letter, String value) {
    return 'Answer $letter: $value';
  }

  @override
  String nrPiSpoken(String coefficient) {
    return '$coefficient times pi';
  }

  @override
  String nrSqrtSpoken(String coefficient, String radicand) {
    return '$coefficient times the square root of $radicand';
  }

  @override
  String get nrFbStepCompleted => 'Right! On to the next question.';

  @override
  String nrFbSolved(String answer) {
    return 'Correct: $answer.';
  }

  @override
  String get nrFbIncomplete => 'Complete your answer first.';

  @override
  String get nrFbKnownError =>
      'Not quite: this answer comes from a common mistake. Look at your method again.';

  @override
  String get nrFbWrong => 'Not quite. Check your calculation.';

  @override
  String get nrNotToScale => 'Figure not drawn to scale.';

  @override
  String get pilotNotice =>
      'Pilot version: content checked by the team, teacher review in progress. Please tell us about any mistake.';

  @override
  String get feedbackPrompt => 'Your feedback';

  @override
  String get feedbackUnderstood => 'I understood';

  @override
  String get feedbackNotUnderstood => 'I didn\'t understand';

  @override
  String get feedbackErrorSuspected => 'I think there\'s a mistake';

  @override
  String get feedbackThanks => 'Thanks, noted.';

  @override
  String get feedbackAddComment => 'Add a comment';

  @override
  String get feedbackCommentHint => 'Optional, for adults only';

  @override
  String get feedbackSave => 'Save';

  @override
  String get feedbackExport => 'Export the feedback summary';

  @override
  String get feedbackExportInfo =>
      'Anonymous summary of the \"I understood / I didn\'t understand / mistake\" buttons, to send to the team. No first names.';

  @override
  String feedbackExportDone(String file) {
    return 'Summary saved: $file';
  }

  @override
  String get fxTopShort => 'Top';

  @override
  String get fxBottomShort => 'Bottom';

  @override
  String get learningTrack => 'Learning path';

  @override
  String get trackCore => 'Main path';

  @override
  String get trackAsvab => 'ASVAB math';

  @override
  String get trackAfct => 'AFCT (GT score)';

  @override
  String get trackDedicatedInfo =>
      'In English. Practice only: this is not an official ASVAB or AFCT product, and scores are practice estimates.';

  @override
  String get mockTests => 'Practice tests';

  @override
  String get mockTestsIntro =>
      'Original questions in the style of the ASVAB math subtests. Not real ASVAB questions.';

  @override
  String get mockDisclaimer =>
      'This is a practice estimate, not an official ASVAB or AFQT score.';

  @override
  String get mockSubtestAr => 'Arithmetic Reasoning (AR)';

  @override
  String get mockSubtestMk => 'Mathematics Knowledge (MK)';

  @override
  String mockSubtestInfo(int count, int minutes) {
    return '$count questions · $minutes min when timed';
  }

  @override
  String mockForm(String form) {
    return 'Form $form';
  }

  @override
  String get mockStartTimed => 'Timed';

  @override
  String get mockStartPractice => 'Practice (untimed)';

  @override
  String mockLastScore(int correct, int total) {
    return 'Last result: $correct/$total';
  }

  @override
  String get mockNoForms => 'No practice test is available yet.';

  @override
  String mockQuestion(int index, int total) {
    return 'Question $index of $total';
  }

  @override
  String mockTimeLeft(String time) {
    return 'Time left: $time';
  }

  @override
  String get mockAnswer => 'Answer';

  @override
  String get mockNext => 'Next question';

  @override
  String get mockSeeResults => 'See results';

  @override
  String get mockCorrect => 'Correct.';

  @override
  String get mockIncorrect => 'Not quite. The correct answer is:';

  @override
  String get mockTimeUp => 'Time is up. Unanswered questions count as missed.';

  @override
  String get mockLeaveTitle => 'Leave the test?';

  @override
  String get mockLeaveBody => 'This test will not be scored.';

  @override
  String get mockLeave => 'Leave';

  @override
  String get mockStay => 'Keep going';

  @override
  String get mockResults => 'Results';

  @override
  String mockScore(int correct, int total, int percent) {
    return 'Practice score: $correct/$total ($percent%)';
  }

  @override
  String mockUnanswered(int count) {
    return 'Unanswered: $count';
  }

  @override
  String mockTimeUsed(String time) {
    return 'Time used: $time';
  }

  @override
  String get mockFrequentErrors => 'Frequent mistakes';

  @override
  String get mockConceptsToReview => 'Concepts to review in your path';

  @override
  String get mockNoMistakes => 'No mistakes. Well done!';

  @override
  String mockErrorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get mockBack => 'Back to practice tests';

  @override
  String get mockDisclaimerGt =>
      'This is a practice estimate, not an official ASVAB, AFCT, AFQT or GT score.';

  @override
  String get gtTitle => 'GT score (Army)';

  @override
  String get gtExplain => 'GT combines two parts of the test:';

  @override
  String get gtPartVe =>
      'VE (verbal: Word Knowledge + Paragraph Comprehension): coming with the reading module.';

  @override
  String get gtPartAr => 'AR (Arithmetic Reasoning): you can practice it here.';

  @override
  String get gtNoNumber => 'The app does not compute a GT score.';

  @override
  String get gtOfficialSource =>
      'Your official GT score comes from your ASVAB or AFCT results. Ask your Education Center or recruiter.';

  @override
  String gtArEstimate(int correct, int total, int percent) {
    return 'Your AR practice estimate: $correct/$total ($percent%)';
  }

  @override
  String get gtArNone => 'Take an AR practice test to see your estimate.';

  @override
  String gtToWorkOn(String concepts) {
    return 'To work on: $concepts';
  }
}
