import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ta'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'SAFELY'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Know Your Rights. Stay Safe.'**
  String get appTagline;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @learn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learn;

  /// No description provided for @quiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @searchTopics.
  ///
  /// In en, this message translates to:
  /// **'Search safety topics'**
  String get searchTopics;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by topic, right, or keyword'**
  String get searchHint;

  /// No description provided for @searchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchEmptyTitle;

  /// No description provided for @searchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different keyword or browse categories.'**
  String get searchEmptyBody;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @dailyTip.
  ///
  /// In en, this message translates to:
  /// **'Daily safety tip'**
  String get dailyTip;

  /// No description provided for @featuredTopic.
  ///
  /// In en, this message translates to:
  /// **'Featured topic'**
  String get featuredTopic;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get quickActions;

  /// No description provided for @emergencyHelp.
  ///
  /// In en, this message translates to:
  /// **'Emergency help'**
  String get emergencyHelp;

  /// No description provided for @takeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Take quiz'**
  String get takeQuiz;

  /// No description provided for @learningProgress.
  ///
  /// In en, this message translates to:
  /// **'Learning progress'**
  String get learningProgress;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @seeDetails.
  ///
  /// In en, this message translates to:
  /// **'See details'**
  String get seeDetails;

  /// No description provided for @topics.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get topics;

  /// No description provided for @topicCount.
  ///
  /// In en, this message translates to:
  /// **'{count} topics'**
  String topicCount(int count);

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @noBookmarksTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved topics yet'**
  String get noBookmarksTitle;

  /// No description provided for @noBookmarksBody.
  ///
  /// In en, this message translates to:
  /// **'Save topics you want to revisit quickly.'**
  String get noBookmarksBody;

  /// No description provided for @removeBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get removeBookmark;

  /// No description provided for @bookmarkRemoved.
  ///
  /// In en, this message translates to:
  /// **'Bookmark removed'**
  String get bookmarkRemoved;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @savedLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedLabel;

  /// No description provided for @markCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get markCompleted;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @rights.
  ///
  /// In en, this message translates to:
  /// **'Your rights'**
  String get rights;

  /// No description provided for @realLifeExample.
  ///
  /// In en, this message translates to:
  /// **'Real-life example'**
  String get realLifeExample;

  /// No description provided for @whatToDo.
  ///
  /// In en, this message translates to:
  /// **'What to do'**
  String get whatToDo;

  /// No description provided for @precautions.
  ///
  /// In en, this message translates to:
  /// **'Precautions'**
  String get precautions;

  /// No description provided for @officialReferences.
  ///
  /// In en, this message translates to:
  /// **'Official references'**
  String get officialReferences;

  /// No description provided for @lastReviewed.
  ///
  /// In en, this message translates to:
  /// **'Last reviewed: {date}'**
  String lastReviewed(String date);

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get openLink;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link'**
  String get couldNotOpenLink;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Important note'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerShort.
  ///
  /// In en, this message translates to:
  /// **'Educational information only. Not legal advice or an emergency service.'**
  String get disclaimerShort;

  /// No description provided for @notEmergencyService.
  ///
  /// In en, this message translates to:
  /// **'SAFELY is not an emergency service. In danger, call 112 now.'**
  String get notEmergencyService;

  /// No description provided for @callNow.
  ///
  /// In en, this message translates to:
  /// **'Call now'**
  String get callNow;

  /// No description provided for @calling.
  ///
  /// In en, this message translates to:
  /// **'Opening dialer...'**
  String get calling;

  /// No description provided for @callFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open dialer. Please dial manually.'**
  String get callFailed;

  /// No description provided for @emergencyNumbers.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get emergencyNumbers;

  /// No description provided for @womenHelplines.
  ///
  /// In en, this message translates to:
  /// **'Women and child support'**
  String get womenHelplines;

  /// No description provided for @cyberHelplines.
  ///
  /// In en, this message translates to:
  /// **'Cyber and financial fraud'**
  String get cyberHelplines;

  /// No description provided for @otherHelplines.
  ///
  /// In en, this message translates to:
  /// **'Other support'**
  String get otherHelplines;

  /// No description provided for @cyberCrimePortal.
  ///
  /// In en, this message translates to:
  /// **'Cybercrime portal'**
  String get cyberCrimePortal;

  /// No description provided for @visitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit website'**
  String get visitWebsite;

  /// No description provided for @safetyGuidance.
  ///
  /// In en, this message translates to:
  /// **'Safety guidance'**
  String get safetyGuidance;

  /// No description provided for @emergencyGuidance1.
  ///
  /// In en, this message translates to:
  /// **'If you are in immediate danger, move to a safe place if possible and call 112.'**
  String get emergencyGuidance1;

  /// No description provided for @emergencyGuidance2.
  ///
  /// In en, this message translates to:
  /// **'Share your exact location, what happened, and any injuries.'**
  String get emergencyGuidance2;

  /// No description provided for @emergencyGuidance3.
  ///
  /// In en, this message translates to:
  /// **'For cyber financial fraud, call 1930 as quickly as possible.'**
  String get emergencyGuidance3;

  /// No description provided for @emergencyGuidance4.
  ///
  /// In en, this message translates to:
  /// **'Do not share OTPs, PINs, or passwords with callers claiming to be officials.'**
  String get emergencyGuidance4;

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety quiz'**
  String get quizTitle;

  /// No description provided for @quizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge and learn the right action.'**
  String get quizSubtitle;

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get startQuiz;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(int current, int total);

  /// No description provided for @chooseAnswer.
  ///
  /// In en, this message translates to:
  /// **'Choose an answer'**
  String get chooseAnswer;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect'**
  String get incorrect;

  /// No description provided for @explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanation;

  /// No description provided for @yourScore.
  ///
  /// In en, this message translates to:
  /// **'Your score'**
  String get yourScore;

  /// No description provided for @scorePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String scorePercent(int percent);

  /// No description provided for @scoreSummary.
  ///
  /// In en, this message translates to:
  /// **'{score} out of {total} correct'**
  String scoreSummary(int score, int total);

  /// No description provided for @reviewAnswers.
  ///
  /// In en, this message translates to:
  /// **'Review answers'**
  String get reviewAnswers;

  /// No description provided for @retakeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Retake quiz'**
  String get retakeQuiz;

  /// No description provided for @backToQuiz.
  ///
  /// In en, this message translates to:
  /// **'Back to quizzes'**
  String get backToQuiz;

  /// No description provided for @quizHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent quiz results'**
  String get quizHistory;

  /// No description provided for @noQuizHistory.
  ///
  /// In en, this message translates to:
  /// **'No quiz attempts yet.'**
  String get noQuizHistory;

  /// No description provided for @bestScore.
  ///
  /// In en, this message translates to:
  /// **'Best score'**
  String get bestScore;

  /// No description provided for @attempts.
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get attempts;

  /// No description provided for @categoryQuiz.
  ///
  /// In en, this message translates to:
  /// **'Category quiz'**
  String get categoryQuiz;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get selectCategory;

  /// No description provided for @mixedQuiz.
  ///
  /// In en, this message translates to:
  /// **'Mixed quiz (10 questions)'**
  String get mixedQuiz;

  /// No description provided for @questionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String questionsCount(int count);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & Progress'**
  String get profileTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @tamil.
  ///
  /// In en, this message translates to:
  /// **'?????'**
  String get tamil;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @systemTheme.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daily safety tip reminder'**
  String get notificationsSubtitle;

  /// No description provided for @notificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Daily tip reminders enabled'**
  String get notificationsEnabled;

  /// No description provided for @notificationsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Daily tip reminders disabled'**
  String get notificationsDisabled;

  /// No description provided for @testNotification.
  ///
  /// In en, this message translates to:
  /// **'Send test notification'**
  String get testNotification;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @educationalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Educational disclaimer'**
  String get educationalDisclaimer;

  /// No description provided for @aboutSafely.
  ///
  /// In en, this message translates to:
  /// **'About SAFELY'**
  String get aboutSafely;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'App info'**
  String get appInfo;

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// No description provided for @topicsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Topics completed'**
  String get topicsCompleted;

  /// No description provided for @quizzesAttempted.
  ///
  /// In en, this message translates to:
  /// **'Quizzes attempted'**
  String get quizzesAttempted;

  /// No description provided for @bestQuizScore.
  ///
  /// In en, this message translates to:
  /// **'Best quiz score'**
  String get bestQuizScore;

  /// No description provided for @overallProgress.
  ///
  /// In en, this message translates to:
  /// **'Overall progress'**
  String get overallProgress;

  /// No description provided for @categoryProgress.
  ///
  /// In en, this message translates to:
  /// **'Category progress'**
  String get categoryProgress;

  /// No description provided for @noProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Start learning'**
  String get noProgressTitle;

  /// No description provided for @noProgressBody.
  ///
  /// In en, this message translates to:
  /// **'Complete topics and quizzes to track your progress here.'**
  String get noProgressBody;

  /// No description provided for @continueLearning.
  ///
  /// In en, this message translates to:
  /// **'Continue learning'**
  String get continueLearning;

  /// No description provided for @recommendedForYou.
  ///
  /// In en, this message translates to:
  /// **'Recommended for you'**
  String get recommendedForYou;

  /// No description provided for @safetyTips.
  ///
  /// In en, this message translates to:
  /// **'Safety tips'**
  String get safetyTips;

  /// No description provided for @allTopics.
  ///
  /// In en, this message translates to:
  /// **'All topics'**
  String get allTopics;

  /// No description provided for @noTopicsTitle.
  ///
  /// In en, this message translates to:
  /// **'No topics available'**
  String get noTopicsTitle;

  /// No description provided for @noTopicsBody.
  ///
  /// In en, this message translates to:
  /// **'Topics will appear here when content is available.'**
  String get noTopicsBody;

  /// No description provided for @noCategoryTopics.
  ///
  /// In en, this message translates to:
  /// **'No topics in this category yet.'**
  String get noCategoryTopics;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @errorBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this content. Please try again.'**
  String get errorBody;

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred.'**
  String get genericError;

  /// No description provided for @pullToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh'**
  String get pullToRefresh;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @completedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedOn;

  /// No description provided for @notCompleted.
  ///
  /// In en, this message translates to:
  /// **'Not completed yet'**
  String get notCompleted;

  /// No description provided for @lesson.
  ///
  /// In en, this message translates to:
  /// **'Lesson'**
  String get lesson;

  /// No description provided for @lessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get lessons;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @bookmarkAdded.
  ///
  /// In en, this message translates to:
  /// **'Topic saved'**
  String get bookmarkAdded;

  /// No description provided for @bookmarkExists.
  ///
  /// In en, this message translates to:
  /// **'Topic is already saved'**
  String get bookmarkExists;

  /// No description provided for @progressUpdated.
  ///
  /// In en, this message translates to:
  /// **'Progress updated'**
  String get progressUpdated;

  /// No description provided for @languageChanged.
  ///
  /// In en, this message translates to:
  /// **'Language updated'**
  String get languageChanged;

  /// No description provided for @themeChanged.
  ///
  /// In en, this message translates to:
  /// **'Theme updated'**
  String get themeChanged;

  /// No description provided for @noNotificationsSupported.
  ///
  /// In en, this message translates to:
  /// **'Notifications are available on Android devices.'**
  String get noNotificationsSupported;

  /// No description provided for @testNotificationSent.
  ///
  /// In en, this message translates to:
  /// **'Test notification sent'**
  String get testNotificationSent;

  /// No description provided for @notificationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission was not granted.'**
  String get notificationPermissionDenied;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'SAFELY is an offline safety and legal awareness app for India. It helps people learn practical rights, safe actions, and trusted official resources in simple language.'**
  String get aboutBody;

  /// No description provided for @missionTitle.
  ///
  /// In en, this message translates to:
  /// **'Our mission'**
  String get missionTitle;

  /// No description provided for @missionBody.
  ///
  /// In en, this message translates to:
  /// **'Make safety and rights information easy to understand, available offline, and useful in everyday life.'**
  String get missionBody;

  /// No description provided for @featuresTitle.
  ///
  /// In en, this message translates to:
  /// **'What you can do'**
  String get featuresTitle;

  /// No description provided for @featureLearn.
  ///
  /// In en, this message translates to:
  /// **'Read simple bilingual safety lessons.'**
  String get featureLearn;

  /// No description provided for @featureQuiz.
  ///
  /// In en, this message translates to:
  /// **'Check understanding with quizzes.'**
  String get featureQuiz;

  /// No description provided for @featureSave.
  ///
  /// In en, this message translates to:
  /// **'Save important topics for quick access.'**
  String get featureSave;

  /// No description provided for @featureEmergency.
  ///
  /// In en, this message translates to:
  /// **'Find verified emergency numbers and official links.'**
  String get featureEmergency;

  /// No description provided for @featureProgress.
  ///
  /// In en, this message translates to:
  /// **'Track learning progress on your device.'**
  String get featureProgress;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'SAFELY stores your learning data locally on this device using SQLite and app settings storage. The app does not require an account and does not upload your personal learning data to a cloud server.'**
  String get privacyBody;

  /// No description provided for @privacyPointLocal.
  ///
  /// In en, this message translates to:
  /// **'Local only: bookmarks, quiz results, progress, and settings stay on your device.'**
  String get privacyPointLocal;

  /// No description provided for @privacyPointNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account: you can use SAFELY without sign-in.'**
  String get privacyPointNoAccount;

  /// No description provided for @privacyPointNoCloud.
  ///
  /// In en, this message translates to:
  /// **'No cloud sync: your data is not sent to Firebase or any cloud database.'**
  String get privacyPointNoCloud;

  /// No description provided for @privacyPointPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions: internet is used only when you choose to open an official website or place a call through your phone\'s dialer.'**
  String get privacyPointPermissions;

  /// No description provided for @privacyPointControl.
  ///
  /// In en, this message translates to:
  /// **'Control: you can remove saved topics and reset local app data by uninstalling the app or clearing app data.'**
  String get privacyPointControl;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'SAFELY provides general educational awareness information about safety and rights in India. It is not legal advice, not a substitute for professional counsel, and not an emergency response service. Laws and procedures can change and may vary by situation and location.'**
  String get disclaimerBody;

  /// No description provided for @disclaimerPointVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify important actions with official authorities or a qualified legal professional.'**
  String get disclaimerPointVerify;

  /// No description provided for @disclaimerPointEmergency.
  ///
  /// In en, this message translates to:
  /// **'In an emergency, contact local emergency services immediately (112 in India).'**
  String get disclaimerPointEmergency;

  /// No description provided for @disclaimerPointSources.
  ///
  /// In en, this message translates to:
  /// **'Official sources and links are provided for reference and learning.'**
  String get disclaimerPointSources;

  /// No description provided for @sourcesAndReview.
  ///
  /// In en, this message translates to:
  /// **'Sources and review'**
  String get sourcesAndReview;

  /// No description provided for @lastContentReview.
  ///
  /// In en, this message translates to:
  /// **'Content last reviewed: 2026-12-01'**
  String get lastContentReview;

  /// No description provided for @contactEmergencyServices.
  ///
  /// In en, this message translates to:
  /// **'Contact emergency services'**
  String get contactEmergencyServices;

  /// No description provided for @openInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get openInBrowser;

  /// No description provided for @categoryPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal Safety'**
  String get categoryPersonal;

  /// No description provided for @categoryWomen.
  ///
  /// In en, this message translates to:
  /// **'Women\'s Safety'**
  String get categoryWomen;

  /// No description provided for @categoryChildren.
  ///
  /// In en, this message translates to:
  /// **'Children\'s Safety'**
  String get categoryChildren;

  /// No description provided for @categorySenior.
  ///
  /// In en, this message translates to:
  /// **'Senior Citizens\' Safety'**
  String get categorySenior;

  /// No description provided for @categoryWorkplace.
  ///
  /// In en, this message translates to:
  /// **'Workplace Rights & Safety'**
  String get categoryWorkplace;

  /// No description provided for @categoryCyber.
  ///
  /// In en, this message translates to:
  /// **'Cyber Safety'**
  String get categoryCyber;

  /// No description provided for @categoryPublic.
  ///
  /// In en, this message translates to:
  /// **'Public Safety'**
  String get categoryPublic;

  /// No description provided for @categoryConsumer.
  ///
  /// In en, this message translates to:
  /// **'Consumer Rights'**
  String get categoryConsumer;

  /// No description provided for @categoryRoad.
  ///
  /// In en, this message translates to:
  /// **'Road & Travel Safety'**
  String get categoryRoad;

  /// No description provided for @categoryEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency Preparedness'**
  String get categoryEmergency;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to SAFELY'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Simple, trusted safety and rights guidance for everyday life in India.'**
  String get welcomeBody;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Know your rights'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Learn practical legal rights and protections in simple English and Tamil.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Stay safe'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Get clear steps for common safety situations at home, work, online, and in public.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Take the right action'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Find verified helplines, official resources, and quizzes to build confidence.'**
  String get onboardingBody3;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextStep;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Stay informed. Stay safe.'**
  String get homeGreeting;

  /// No description provided for @homeSubGreeting.
  ///
  /// In en, this message translates to:
  /// **'Learn your rights and practical safety actions.'**
  String get homeSubGreeting;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @dailyPractice.
  ///
  /// In en, this message translates to:
  /// **'Daily practice'**
  String get dailyPractice;

  /// No description provided for @exploreCategories.
  ///
  /// In en, this message translates to:
  /// **'Explore categories'**
  String get exploreCategories;

  /// No description provided for @yourProgress.
  ///
  /// In en, this message translates to:
  /// **'Your progress'**
  String get yourProgress;

  /// No description provided for @progressPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String progressPercent(int percent);

  /// No description provided for @completedLessons.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} lessons completed'**
  String completedLessons(int done, int total);

  /// No description provided for @quizScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Best quiz: {percent}%'**
  String quizScoreLabel(int percent);

  /// No description provided for @noRecentQuiz.
  ///
  /// In en, this message translates to:
  /// **'No quiz attempted yet'**
  String get noRecentQuiz;

  /// No description provided for @startLearning.
  ///
  /// In en, this message translates to:
  /// **'Start learning'**
  String get startLearning;

  /// No description provided for @openSafety.
  ///
  /// In en, this message translates to:
  /// **'Open safety tips'**
  String get openSafety;

  /// No description provided for @emergencyBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Need urgent help?'**
  String get emergencyBannerTitle;

  /// No description provided for @emergencyBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Call 112 for police, fire, or ambulance emergency.'**
  String get emergencyBannerBody;

  /// No description provided for @tapToCall.
  ///
  /// In en, this message translates to:
  /// **'Tap to call'**
  String get tapToCall;

  /// No description provided for @helplineNumber.
  ///
  /// In en, this message translates to:
  /// **'Number: {number}'**
  String helplineNumber(String number);

  /// No description provided for @available24x7.
  ///
  /// In en, this message translates to:
  /// **'Available 24x7'**
  String get available24x7;

  /// No description provided for @availability.
  ///
  /// In en, this message translates to:
  /// **'Availability: {value}'**
  String availability(String value);

  /// No description provided for @aboutThisService.
  ///
  /// In en, this message translates to:
  /// **'About this service'**
  String get aboutThisService;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get source;

  /// No description provided for @police.
  ///
  /// In en, this message translates to:
  /// **'Police'**
  String get police;

  /// No description provided for @ambulance.
  ///
  /// In en, this message translates to:
  /// **'Ambulance'**
  String get ambulance;

  /// No description provided for @fire.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get fire;

  /// No description provided for @women.
  ///
  /// In en, this message translates to:
  /// **'Women'**
  String get women;

  /// No description provided for @child.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get child;

  /// No description provided for @cyber.
  ///
  /// In en, this message translates to:
  /// **'Cyber'**
  String get cyber;

  /// No description provided for @roadHelp.
  ///
  /// In en, this message translates to:
  /// **'Road'**
  String get roadHelp;

  /// No description provided for @learnTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn safety topics'**
  String get learnTabTitle;

  /// No description provided for @learnTabBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a category and read practical lessons.'**
  String get learnTabBody;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @beginnerFriendly.
  ///
  /// In en, this message translates to:
  /// **'Beginner friendly'**
  String get beginnerFriendly;

  /// No description provided for @officialInfo.
  ///
  /// In en, this message translates to:
  /// **'Official info'**
  String get officialInfo;

  /// No description provided for @savedTopics.
  ///
  /// In en, this message translates to:
  /// **'Saved topics'**
  String get savedTopics;

  /// No description provided for @savedTopicsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your bookmarked lessons'**
  String get savedTopicsSubtitle;

  /// No description provided for @emptySaved.
  ///
  /// In en, this message translates to:
  /// **'Save a topic to see it here.'**
  String get emptySaved;

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'Search results'**
  String get searchResults;

  /// No description provided for @resultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String resultsCount(int count);

  /// No description provided for @typeToSearch.
  ///
  /// In en, this message translates to:
  /// **'Type to search topics, rights, and keywords.'**
  String get typeToSearch;

  /// No description provided for @topicNotFound.
  ///
  /// In en, this message translates to:
  /// **'Topic not found'**
  String get topicNotFound;

  /// No description provided for @loadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Loading your progress...'**
  String get loadingProgress;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'SAFELY daily safety tip'**
  String get notificationTitle;

  /// No description provided for @notificationBodyDefault.
  ///
  /// In en, this message translates to:
  /// **'Open SAFELY to learn one small safety action today.'**
  String get notificationBodyDefault;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Daily safety reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders to learn a safety tip.'**
  String get reminderChannelDescription;

  /// No description provided for @selectAnswerFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select an answer to continue.'**
  String get selectAnswerFirst;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @yourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get yourAnswer;

  /// No description provided for @question.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @outOf.
  ///
  /// In en, this message translates to:
  /// **'out of'**
  String get outOf;

  /// No description provided for @percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get percentage;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @noResultsForCategory.
  ///
  /// In en, this message translates to:
  /// **'No content found for this category.'**
  String get noResultsForCategory;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get appVersion;

  /// No description provided for @buildInfo.
  ///
  /// In en, this message translates to:
  /// **'Build info'**
  String get buildInfo;

  /// No description provided for @offlineReady.
  ///
  /// In en, this message translates to:
  /// **'Offline ready'**
  String get offlineReady;

  /// No description provided for @offlineReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Core lessons, quizzes, and saved progress work without internet.'**
  String get offlineReadyBody;

  /// No description provided for @privacySummary.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this device.'**
  String get privacySummary;

  /// No description provided for @disclaimerSummary.
  ///
  /// In en, this message translates to:
  /// **'Educational use only. Verify with official sources.'**
  String get disclaimerSummary;

  /// No description provided for @aboutSummary.
  ///
  /// In en, this message translates to:
  /// **'Safety and rights awareness for India.'**
  String get aboutSummary;

  /// No description provided for @emergencyDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers are provided for convenience. Availability and response may vary by location.'**
  String get emergencyDisclaimer;

  /// No description provided for @callHelpline.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String callHelpline(String name);

  /// No description provided for @shareLocationTip.
  ///
  /// In en, this message translates to:
  /// **'If safe, share your location with responders or a trusted person.'**
  String get shareLocationTip;

  /// No description provided for @nationalHelplines.
  ///
  /// In en, this message translates to:
  /// **'National helplines'**
  String get nationalHelplines;

  /// No description provided for @supportServices.
  ///
  /// In en, this message translates to:
  /// **'Support services'**
  String get supportServices;

  /// No description provided for @legalAid.
  ///
  /// In en, this message translates to:
  /// **'Legal aid & rights bodies'**
  String get legalAid;

  /// No description provided for @moreInfo.
  ///
  /// In en, this message translates to:
  /// **'More info'**
  String get moreInfo;

  /// No description provided for @lessonCompleted.
  ///
  /// In en, this message translates to:
  /// **'Lesson marked as completed'**
  String get lessonCompleted;

  /// No description provided for @lessonNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'Lesson marked as not completed'**
  String get lessonNotCompleted;

  /// No description provided for @bookmarksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String bookmarksCount(int count);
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
      <String>['en', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
