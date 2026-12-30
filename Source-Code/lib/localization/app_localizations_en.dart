// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'SAFELY';

  @override
  String get appTagline => 'Know Your Rights. Stay Safe.';

  @override
  String get home => 'Home';

  @override
  String get learn => 'Learn';

  @override
  String get quiz => 'Quiz';

  @override
  String get saved => 'Saved';

  @override
  String get profile => 'Profile';

  @override
  String get searchTopics => 'Search safety topics';

  @override
  String get searchHint => 'Search by topic, right, or keyword';

  @override
  String get searchEmptyTitle => 'No results found';

  @override
  String get searchEmptyBody => 'Try a different keyword or browse categories.';

  @override
  String get categories => 'Categories';

  @override
  String get dailyTip => 'Daily safety tip';

  @override
  String get featuredTopic => 'Featured topic';

  @override
  String get quickActions => 'Quick actions';

  @override
  String get emergencyHelp => 'Emergency help';

  @override
  String get takeQuiz => 'Take quiz';

  @override
  String get learningProgress => 'Learning progress';

  @override
  String get viewAll => 'View all';

  @override
  String get seeDetails => 'See details';

  @override
  String get topics => 'Topics';

  @override
  String topicCount(int count) {
    return '$count topics';
  }

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get noBookmarksTitle => 'No saved topics yet';

  @override
  String get noBookmarksBody => 'Save topics you want to revisit quickly.';

  @override
  String get removeBookmark => 'Remove bookmark';

  @override
  String get bookmarkRemoved => 'Bookmark removed';

  @override
  String get undo => 'Undo';

  @override
  String get save => 'Save';

  @override
  String get savedLabel => 'Saved';

  @override
  String get markCompleted => 'Mark as completed';

  @override
  String get completed => 'Completed';

  @override
  String get rights => 'Your rights';

  @override
  String get realLifeExample => 'Real-life example';

  @override
  String get whatToDo => 'What to do';

  @override
  String get precautions => 'Precautions';

  @override
  String get officialReferences => 'Official references';

  @override
  String lastReviewed(String date) {
    return 'Last reviewed: $date';
  }

  @override
  String get openLink => 'Open link';

  @override
  String get couldNotOpenLink => 'Could not open link';

  @override
  String get disclaimerTitle => 'Important note';

  @override
  String get disclaimerShort =>
      'Educational information only. Not legal advice or an emergency service.';

  @override
  String get notEmergencyService =>
      'SAFELY is not an emergency service. In danger, call 112 now.';

  @override
  String get callNow => 'Call now';

  @override
  String get calling => 'Opening dialer...';

  @override
  String get callFailed => 'Could not open dialer. Please dial manually.';

  @override
  String get emergencyNumbers => 'Emergency numbers';

  @override
  String get womenHelplines => 'Women and child support';

  @override
  String get cyberHelplines => 'Cyber and financial fraud';

  @override
  String get otherHelplines => 'Other support';

  @override
  String get cyberCrimePortal => 'Cybercrime portal';

  @override
  String get visitWebsite => 'Visit website';

  @override
  String get safetyGuidance => 'Safety guidance';

  @override
  String get emergencyGuidance1 =>
      'If you are in immediate danger, move to a safe place if possible and call 112.';

  @override
  String get emergencyGuidance2 =>
      'Share your exact location, what happened, and any injuries.';

  @override
  String get emergencyGuidance3 =>
      'For cyber financial fraud, call 1930 as quickly as possible.';

  @override
  String get emergencyGuidance4 =>
      'Do not share OTPs, PINs, or passwords with callers claiming to be officials.';

  @override
  String get quizTitle => 'Safety quiz';

  @override
  String get quizSubtitle => 'Test your knowledge and learn the right action.';

  @override
  String get startQuiz => 'Start quiz';

  @override
  String get continueLabel => 'Continue';

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get submit => 'Submit';

  @override
  String questionOf(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get chooseAnswer => 'Choose an answer';

  @override
  String get correct => 'Correct';

  @override
  String get incorrect => 'Incorrect';

  @override
  String get explanation => 'Explanation';

  @override
  String get yourScore => 'Your score';

  @override
  String scorePercent(int percent) {
    return '$percent%';
  }

  @override
  String scoreSummary(int score, int total) {
    return '$score out of $total correct';
  }

  @override
  String get reviewAnswers => 'Review answers';

  @override
  String get retakeQuiz => 'Retake quiz';

  @override
  String get backToQuiz => 'Back to quizzes';

  @override
  String get quizHistory => 'Recent quiz results';

  @override
  String get noQuizHistory => 'No quiz attempts yet.';

  @override
  String get bestScore => 'Best score';

  @override
  String get attempts => 'Attempts';

  @override
  String get categoryQuiz => 'Category quiz';

  @override
  String get allCategories => 'All categories';

  @override
  String get selectCategory => 'Select a category';

  @override
  String get mixedQuiz => 'Mixed quiz (10 questions)';

  @override
  String questionsCount(int count) {
    return '$count questions';
  }

  @override
  String get profileTitle => 'Profile & Progress';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get tamil => '?????';

  @override
  String get theme => 'Theme';

  @override
  String get systemTheme => 'System';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle => 'Daily safety tip reminder';

  @override
  String get notificationsEnabled => 'Daily tip reminders enabled';

  @override
  String get notificationsDisabled => 'Daily tip reminders disabled';

  @override
  String get testNotification => 'Send test notification';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get educationalDisclaimer => 'Educational disclaimer';

  @override
  String get aboutSafely => 'About SAFELY';

  @override
  String get appInfo => 'App info';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get topicsCompleted => 'Topics completed';

  @override
  String get quizzesAttempted => 'Quizzes attempted';

  @override
  String get bestQuizScore => 'Best quiz score';

  @override
  String get overallProgress => 'Overall progress';

  @override
  String get categoryProgress => 'Category progress';

  @override
  String get noProgressTitle => 'Start learning';

  @override
  String get noProgressBody =>
      'Complete topics and quizzes to track your progress here.';

  @override
  String get continueLearning => 'Continue learning';

  @override
  String get recommendedForYou => 'Recommended for you';

  @override
  String get safetyTips => 'Safety tips';

  @override
  String get allTopics => 'All topics';

  @override
  String get noTopicsTitle => 'No topics available';

  @override
  String get noTopicsBody =>
      'Topics will appear here when content is available.';

  @override
  String get noCategoryTopics => 'No topics in this category yet.';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading...';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorBody => 'We couldn\'t load this content. Please try again.';

  @override
  String get genericError => 'An unexpected error occurred.';

  @override
  String get pullToRefresh => 'Pull to refresh';

  @override
  String get open => 'Open';

  @override
  String get close => 'Close';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get today => 'Today';

  @override
  String get completedOn => 'Completed';

  @override
  String get notCompleted => 'Not completed yet';

  @override
  String get lesson => 'Lesson';

  @override
  String get lessons => 'Lessons';

  @override
  String get readMore => 'Read more';

  @override
  String get bookmarkAdded => 'Topic saved';

  @override
  String get bookmarkExists => 'Topic is already saved';

  @override
  String get progressUpdated => 'Progress updated';

  @override
  String get languageChanged => 'Language updated';

  @override
  String get themeChanged => 'Theme updated';

  @override
  String get noNotificationsSupported =>
      'Notifications are available on Android devices.';

  @override
  String get testNotificationSent => 'Test notification sent';

  @override
  String get notificationPermissionDenied =>
      'Notification permission was not granted.';

  @override
  String get aboutBody =>
      'SAFELY is an offline safety and legal awareness app for India. It helps people learn practical rights, safe actions, and trusted official resources in simple language.';

  @override
  String get missionTitle => 'Our mission';

  @override
  String get missionBody =>
      'Make safety and rights information easy to understand, available offline, and useful in everyday life.';

  @override
  String get featuresTitle => 'What you can do';

  @override
  String get featureLearn => 'Read simple bilingual safety lessons.';

  @override
  String get featureQuiz => 'Check understanding with quizzes.';

  @override
  String get featureSave => 'Save important topics for quick access.';

  @override
  String get featureEmergency =>
      'Find verified emergency numbers and official links.';

  @override
  String get featureProgress => 'Track learning progress on your device.';

  @override
  String get privacyBody =>
      'SAFELY stores your learning data locally on this device using SQLite and app settings storage. The app does not require an account and does not upload your personal learning data to a cloud server.';

  @override
  String get privacyPointLocal =>
      'Local only: bookmarks, quiz results, progress, and settings stay on your device.';

  @override
  String get privacyPointNoAccount =>
      'No account: you can use SAFELY without sign-in.';

  @override
  String get privacyPointNoCloud =>
      'No cloud sync: your data is not sent to Firebase or any cloud database.';

  @override
  String get privacyPointPermissions =>
      'Permissions: internet is used only when you choose to open an official website or place a call through your phone\'s dialer.';

  @override
  String get privacyPointControl =>
      'Control: you can remove saved topics and reset local app data by uninstalling the app or clearing app data.';

  @override
  String get disclaimerBody =>
      'SAFELY provides general educational awareness information about safety and rights in India. It is not legal advice, not a substitute for professional counsel, and not an emergency response service. Laws and procedures can change and may vary by situation and location.';

  @override
  String get disclaimerPointVerify =>
      'Verify important actions with official authorities or a qualified legal professional.';

  @override
  String get disclaimerPointEmergency =>
      'In an emergency, contact local emergency services immediately (112 in India).';

  @override
  String get disclaimerPointSources =>
      'Official sources and links are provided for reference and learning.';

  @override
  String get sourcesAndReview => 'Sources and review';

  @override
  String get lastContentReview => 'Content last reviewed: 2026-12-01';

  @override
  String get contactEmergencyServices => 'Contact emergency services';

  @override
  String get openInBrowser => 'Open in browser';

  @override
  String get categoryPersonal => 'Personal Safety';

  @override
  String get categoryWomen => 'Women\'s Safety';

  @override
  String get categoryChildren => 'Children\'s Safety';

  @override
  String get categorySenior => 'Senior Citizens\' Safety';

  @override
  String get categoryWorkplace => 'Workplace Rights & Safety';

  @override
  String get categoryCyber => 'Cyber Safety';

  @override
  String get categoryPublic => 'Public Safety';

  @override
  String get categoryConsumer => 'Consumer Rights';

  @override
  String get categoryRoad => 'Road & Travel Safety';

  @override
  String get categoryEmergency => 'Emergency Preparedness';

  @override
  String get welcomeTitle => 'Welcome to SAFELY';

  @override
  String get welcomeBody =>
      'Simple, trusted safety and rights guidance for everyday life in India.';

  @override
  String get onboardingTitle1 => 'Know your rights';

  @override
  String get onboardingBody1 =>
      'Learn practical legal rights and protections in simple English and Tamil.';

  @override
  String get onboardingTitle2 => 'Stay safe';

  @override
  String get onboardingBody2 =>
      'Get clear steps for common safety situations at home, work, online, and in public.';

  @override
  String get onboardingTitle3 => 'Take the right action';

  @override
  String get onboardingBody3 =>
      'Find verified helplines, official resources, and quizzes to build confidence.';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get Started';

  @override
  String get nextStep => 'Next';

  @override
  String get back => 'Back';

  @override
  String get homeGreeting => 'Stay informed. Stay safe.';

  @override
  String get homeSubGreeting =>
      'Learn your rights and practical safety actions.';

  @override
  String get featured => 'Featured';

  @override
  String get dailyPractice => 'Daily practice';

  @override
  String get exploreCategories => 'Explore categories';

  @override
  String get yourProgress => 'Your progress';

  @override
  String progressPercent(int percent) {
    return '$percent% complete';
  }

  @override
  String completedLessons(int done, int total) {
    return '$done of $total lessons completed';
  }

  @override
  String quizScoreLabel(int percent) {
    return 'Best quiz: $percent%';
  }

  @override
  String get noRecentQuiz => 'No quiz attempted yet';

  @override
  String get startLearning => 'Start learning';

  @override
  String get openSafety => 'Open safety tips';

  @override
  String get emergencyBannerTitle => 'Need urgent help?';

  @override
  String get emergencyBannerBody =>
      'Call 112 for police, fire, or ambulance emergency.';

  @override
  String get tapToCall => 'Tap to call';

  @override
  String helplineNumber(String number) {
    return 'Number: $number';
  }

  @override
  String get available24x7 => 'Available 24x7';

  @override
  String availability(String value) {
    return 'Availability: $value';
  }

  @override
  String get aboutThisService => 'About this service';

  @override
  String get source => 'Source';

  @override
  String get police => 'Police';

  @override
  String get ambulance => 'Ambulance';

  @override
  String get fire => 'Fire';

  @override
  String get women => 'Women';

  @override
  String get child => 'Child';

  @override
  String get cyber => 'Cyber';

  @override
  String get roadHelp => 'Road';

  @override
  String get learnTabTitle => 'Learn safety topics';

  @override
  String get learnTabBody => 'Choose a category and read practical lessons.';

  @override
  String get all => 'All';

  @override
  String get beginnerFriendly => 'Beginner friendly';

  @override
  String get officialInfo => 'Official info';

  @override
  String get savedTopics => 'Saved topics';

  @override
  String get savedTopicsSubtitle => 'Your bookmarked lessons';

  @override
  String get emptySaved => 'Save a topic to see it here.';

  @override
  String get searchResults => 'Search results';

  @override
  String resultsCount(int count) {
    return '$count results';
  }

  @override
  String get typeToSearch => 'Type to search topics, rights, and keywords.';

  @override
  String get topicNotFound => 'Topic not found';

  @override
  String get loadingProgress => 'Loading your progress...';

  @override
  String get notificationTitle => 'SAFELY daily safety tip';

  @override
  String get notificationBodyDefault =>
      'Open SAFELY to learn one small safety action today.';

  @override
  String get reminderChannelName => 'Daily safety reminders';

  @override
  String get reminderChannelDescription =>
      'Daily reminders to learn a safety tip.';

  @override
  String get selectAnswerFirst => 'Please select an answer to continue.';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get yourAnswer => 'Your answer';

  @override
  String get question => 'Question';

  @override
  String get retake => 'Retake';

  @override
  String get review => 'Review';

  @override
  String get done => 'Done';

  @override
  String get restart => 'Restart';

  @override
  String get score => 'Score';

  @override
  String get outOf => 'out of';

  @override
  String get percentage => 'Percentage';

  @override
  String get details => 'Details';

  @override
  String get category => 'Category';

  @override
  String get noResultsForCategory => 'No content found for this category.';

  @override
  String get appVersion => 'App version';

  @override
  String get buildInfo => 'Build info';

  @override
  String get offlineReady => 'Offline ready';

  @override
  String get offlineReadyBody =>
      'Core lessons, quizzes, and saved progress work without internet.';

  @override
  String get privacySummary => 'Your data stays on this device.';

  @override
  String get disclaimerSummary =>
      'Educational use only. Verify with official sources.';

  @override
  String get aboutSummary => 'Safety and rights awareness for India.';

  @override
  String get emergencyDisclaimer =>
      'Emergency numbers are provided for convenience. Availability and response may vary by location.';

  @override
  String callHelpline(String name) {
    return 'Call $name';
  }

  @override
  String get shareLocationTip =>
      'If safe, share your location with responders or a trusted person.';

  @override
  String get nationalHelplines => 'National helplines';

  @override
  String get supportServices => 'Support services';

  @override
  String get legalAid => 'Legal aid & rights bodies';

  @override
  String get moreInfo => 'More info';

  @override
  String get lessonCompleted => 'Lesson marked as completed';

  @override
  String get lessonNotCompleted => 'Lesson marked as not completed';

  @override
  String bookmarksCount(int count) {
    return '$count saved';
  }
}
