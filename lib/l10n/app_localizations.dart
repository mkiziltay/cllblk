import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'CallBlocker'**
  String get appName;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'Blocking Rules'**
  String get rules;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'Blocked Calls'**
  String get history;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @allowedNumbers.
  ///
  /// In en, this message translates to:
  /// **'Allowed Numbers'**
  String get allowedNumbers;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @addRule.
  ///
  /// In en, this message translates to:
  /// **'Add New Blocking Rule'**
  String get addRule;

  /// No description provided for @addRuleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new number pattern'**
  String get addRuleSubtitle;

  /// No description provided for @addAllowedNumber.
  ///
  /// In en, this message translates to:
  /// **'Add Number'**
  String get addAllowedNumber;

  /// No description provided for @blockingRules.
  ///
  /// In en, this message translates to:
  /// **'Blocking Rules'**
  String get blockingRules;

  /// No description provided for @blockedCalls.
  ///
  /// In en, this message translates to:
  /// **'Blocked Calls'**
  String get blockedCalls;

  /// No description provided for @allowedNumbersCount.
  ///
  /// In en, this message translates to:
  /// **'Allowed Numbers'**
  String get allowedNumbersCount;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @countryRegion.
  ///
  /// In en, this message translates to:
  /// **'Country / Region'**
  String get countryRegion;

  /// No description provided for @numberPattern.
  ///
  /// In en, this message translates to:
  /// **'Number Pattern'**
  String get numberPattern;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'DATA MANAGEMENT'**
  String get dataManagement;

  /// No description provided for @application.
  ///
  /// In en, this message translates to:
  /// **'APPLICATION'**
  String get application;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreBackup;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About Application'**
  String get about;

  /// No description provided for @navigationHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navigationHome;

  /// No description provided for @navigationRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get navigationRules;

  /// No description provided for @navigationHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navigationHistory;

  /// No description provided for @navigationSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navigationSettings;

  /// No description provided for @permissionChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking permissions...'**
  String get permissionChecking;

  /// No description provided for @contactsPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission required'**
  String get contactsPermissionRequired;

  /// No description provided for @contactsPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission is required for call filtering to work correctly on dual-SIM devices.'**
  String get contactsPermissionDescription;

  /// No description provided for @grantContactsPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Contacts Permission'**
  String get grantContactsPermission;

  /// No description provided for @phonePermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone state permission required'**
  String get phonePermissionRequired;

  /// No description provided for @phonePermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Phone state permission is required to check SIM subscription information on dual-SIM devices.'**
  String get phonePermissionDescription;

  /// No description provided for @grantPhonePermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Phone State Permission'**
  String get grantPhonePermission;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get processing;

  /// No description provided for @blockingEnabled.
  ///
  /// In en, this message translates to:
  /// **'Call blocking enabled'**
  String get blockingEnabled;

  /// No description provided for @blockingEnabledDescription.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission and Android call screening role are enabled.'**
  String get blockingEnabledDescription;

  /// No description provided for @blockingNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Call blocking is not enabled yet'**
  String get blockingNotEnabled;

  /// No description provided for @blockingNotEnabledDescription.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission is granted. Enable the Android call screening role to use call blocking.'**
  String get blockingNotEnabledDescription;

  /// No description provided for @enableBlocking.
  ///
  /// In en, this message translates to:
  /// **'Enable Call Blocking'**
  String get enableBlocking;

  /// No description provided for @addAllowedNumberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage trusted numbers and exempt them from blocking.'**
  String get addAllowedNumberSubtitle;

  /// No description provided for @contactsExplanationTitle.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission required'**
  String get contactsExplanationTitle;

  /// No description provided for @contactsExplanation.
  ///
  /// In en, this message translates to:
  /// **'CallBlocker needs Contacts permission to work correctly with Android\'s call screening mechanism on dual-SIM devices.'**
  String get contactsExplanation;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @roleExplanationTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable call blocking'**
  String get roleExplanationTitle;

  /// No description provided for @roleExplanation.
  ///
  /// In en, this message translates to:
  /// **'CallBlocker needs the Android call screening role to check incoming calls against your blocking rules.'**
  String get roleExplanation;

  /// No description provided for @contactsPermissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission enabled successfully.'**
  String get contactsPermissionGranted;

  /// No description provided for @contactsPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission was not enabled.'**
  String get contactsPermissionDenied;

  /// No description provided for @phonePermissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Phone state permission enabled successfully.'**
  String get phonePermissionGranted;

  /// No description provided for @phonePermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Phone state permission was not enabled.'**
  String get phonePermissionDenied;

  /// No description provided for @roleGranted.
  ///
  /// In en, this message translates to:
  /// **'Call screening role enabled successfully.'**
  String get roleGranted;

  /// No description provided for @roleDenied.
  ///
  /// In en, this message translates to:
  /// **'Call screening role was not enabled.'**
  String get roleDenied;

  /// No description provided for @dataLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get dataLoadError;

  /// No description provided for @permissionCheckError.
  ///
  /// In en, this message translates to:
  /// **'Failed to check permissions'**
  String get permissionCheckError;

  /// No description provided for @roleCheckError.
  ///
  /// In en, this message translates to:
  /// **'Failed to check call screening role'**
  String get roleCheckError;

  /// No description provided for @permissionRequestError.
  ///
  /// In en, this message translates to:
  /// **'Permission request failed'**
  String get permissionRequestError;

  /// No description provided for @contactsPermissionError.
  ///
  /// In en, this message translates to:
  /// **'Failed to obtain Contacts State permission'**
  String get contactsPermissionError;

  /// No description provided for @phonePermissionError.
  ///
  /// In en, this message translates to:
  /// **'Failed to obtain Phone State permission'**
  String get phonePermissionError;

  /// No description provided for @rulesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search rules, numbers or descriptions...'**
  String get rulesSearchHint;

  /// No description provided for @noRulesYet.
  ///
  /// In en, this message translates to:
  /// **'No blocking rules have been added yet.'**
  String get noRulesYet;

  /// No description provided for @noMatchingRules.
  ///
  /// In en, this message translates to:
  /// **'No rules matching your search were found.'**
  String get noMatchingRules;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get noDescription;

  /// No description provided for @selectedRules.
  ///
  /// In en, this message translates to:
  /// **'{count} rules selected'**
  String selectedRules(int count);

  /// No description provided for @clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get clearSelection;

  /// No description provided for @selectVisible.
  ///
  /// In en, this message translates to:
  /// **'Select visible'**
  String get selectVisible;

  /// No description provided for @deselectVisible.
  ///
  /// In en, this message translates to:
  /// **'Deselect visible'**
  String get deselectVisible;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @disable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disable;

  /// No description provided for @bulkDelete.
  ///
  /// In en, this message translates to:
  /// **'Bulk Delete'**
  String get bulkDelete;

  /// No description provided for @bulkDeleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'{count} rules will be deleted. This action cannot be undone. Do you want to continue?'**
  String bulkDeleteConfirmation(int count);

  /// No description provided for @ruleDeleted.
  ///
  /// In en, this message translates to:
  /// **'Rule deleted.'**
  String get ruleDeleted;

  /// No description provided for @rulesDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count} rules deleted.'**
  String rulesDeleted(int count);

  /// No description provided for @ruleStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'{count} Status updated for rules.'**
  String ruleStatusUpdated(int count);

  /// No description provided for @rulesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load rules: {error}'**
  String rulesLoadError(Object error);

  /// No description provided for @ruleUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update status: {error}'**
  String ruleUpdateError(Object error);

  /// No description provided for @ruleDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete rule: {error}'**
  String ruleDeleteError(Object error);

  /// No description provided for @bulkUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Bulk update failed: {error}'**
  String bulkUpdateError(Object error);

  /// No description provided for @bulkDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Bulk delete failed: {error}'**
  String bulkDeleteError(Object error);

  /// No description provided for @historyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load call history: {error}'**
  String historyLoadError(Object error);

  /// No description provided for @unknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get unknownDate;

  /// No description provided for @deleteCallTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete call record'**
  String get deleteCallTitle;

  /// No description provided for @deleteCallConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this blocked call record?'**
  String get deleteCallConfirmation;

  /// No description provided for @deleteAllHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all history'**
  String get deleteAllHistoryTitle;

  /// No description provided for @deleteAllHistoryConfirmation.
  ///
  /// In en, this message translates to:
  /// **'All blocked call records will be permanently deleted. Are you sure?'**
  String get deleteAllHistoryConfirmation;

  /// No description provided for @callDeleted.
  ///
  /// In en, this message translates to:
  /// **'Call record deleted.'**
  String get callDeleted;

  /// No description provided for @callDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete record: {error}'**
  String callDeleteError(Object error);

  /// No description provided for @allHistoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'All call history has been cleared.'**
  String get allHistoryDeleted;

  /// No description provided for @historyDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to clear history: {error}'**
  String historyDeleteError(Object error);

  /// No description provided for @deleteAllHistory.
  ///
  /// In en, this message translates to:
  /// **'Delete all history'**
  String get deleteAllHistory;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noBlockedCalls.
  ///
  /// In en, this message translates to:
  /// **'There are no blocked calls yet.'**
  String get noBlockedCalls;

  /// No description provided for @unknownNumber.
  ///
  /// In en, this message translates to:
  /// **'Unknown number'**
  String get unknownNumber;

  /// No description provided for @matchedRule.
  ///
  /// In en, this message translates to:
  /// **'Rule: {description}'**
  String matchedRule(Object description);

  /// No description provided for @deleteRecord.
  ///
  /// In en, this message translates to:
  /// **'Delete record'**
  String get deleteRecord;

  /// No description provided for @patternEmpty.
  ///
  /// In en, this message translates to:
  /// **'Number pattern cannot be empty.'**
  String get patternEmpty;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Please select a country.'**
  String get selectCountry;

  /// No description provided for @invalidPattern.
  ///
  /// In en, this message translates to:
  /// **'Only digits and * are allowed.'**
  String get invalidPattern;

  /// No description provided for @patternTooShort.
  ///
  /// In en, this message translates to:
  /// **'The pattern must contain at least 3 characters.'**
  String get patternTooShort;

  /// No description provided for @ruleUpdated.
  ///
  /// In en, this message translates to:
  /// **'Rule updated successfully.'**
  String get ruleUpdated;

  /// No description provided for @ruleSaved.
  ///
  /// In en, this message translates to:
  /// **'Rule saved successfully.'**
  String get ruleSaved;

  /// No description provided for @operationFailed.
  ///
  /// In en, this message translates to:
  /// **'The operation could not be completed.'**
  String get operationFailed;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error'**
  String get unexpectedError;

  /// No description provided for @editBlockingRule.
  ///
  /// In en, this message translates to:
  /// **'Edit Blocking Rule'**
  String get editBlockingRule;

  /// No description provided for @newBlockingRule.
  ///
  /// In en, this message translates to:
  /// **'New Blocking Rule'**
  String get newBlockingRule;

  /// No description provided for @editRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Edit the information of the existing blocking rule.'**
  String get editRuleDescription;

  /// No description provided for @createRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a pattern for the phone numbers you want to block.'**
  String get createRuleDescription;

  /// No description provided for @wildcardDescription.
  ///
  /// In en, this message translates to:
  /// **'The * symbol represents any digit.'**
  String get wildcardDescription;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No description provided for @ruleDescription.
  ///
  /// In en, this message translates to:
  /// **'Rule description'**
  String get ruleDescription;

  /// No description provided for @ruleDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'For example: Unwanted calls'**
  String get ruleDescriptionHint;

  /// No description provided for @saveRule.
  ///
  /// In en, this message translates to:
  /// **'Save Rule'**
  String get saveRule;

  /// No description provided for @numbersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load numbers'**
  String get numbersLoadError;

  /// No description provided for @allowedNumberDeleted.
  ///
  /// In en, this message translates to:
  /// **'Allowed number deleted.'**
  String get allowedNumberDeleted;

  /// No description provided for @numberDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete number'**
  String get numberDeleteError;

  /// No description provided for @deleteAllNumbers.
  ///
  /// In en, this message translates to:
  /// **'Delete all numbers'**
  String get deleteAllNumbers;

  /// No description provided for @deleteAllNumbersConfirmation.
  ///
  /// In en, this message translates to:
  /// **'All allowed numbers will be deleted. This action cannot be undone.'**
  String get deleteAllNumbersConfirmation;

  /// No description provided for @deleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAll;

  /// No description provided for @allAllowedNumbersDeleted.
  ///
  /// In en, this message translates to:
  /// **'All allowed numbers have been deleted.'**
  String get allAllowedNumbersDeleted;

  /// No description provided for @deleteNumber.
  ///
  /// In en, this message translates to:
  /// **'Delete number'**
  String get deleteNumber;

  /// No description provided for @deleteNumberConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Remove {description} from the allowed numbers list?'**
  String deleteNumberConfirmation(String description);

  /// No description provided for @noAllowedNumbers.
  ///
  /// In en, this message translates to:
  /// **'There are no allowed numbers yet.'**
  String get noAllowedNumbers;

  /// No description provided for @addTrustedNumbersDescription.
  ///
  /// In en, this message translates to:
  /// **'You can add your trusted numbers.'**
  String get addTrustedNumbersDescription;

  /// No description provided for @allowedNumber.
  ///
  /// In en, this message translates to:
  /// **'Allowed number'**
  String get allowedNumber;

  /// No description provided for @numberPatternEmpty.
  ///
  /// In en, this message translates to:
  /// **'Number pattern cannot be empty.'**
  String get numberPatternEmpty;

  /// No description provided for @countrySelectionRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select a country.'**
  String get countrySelectionRequired;

  /// No description provided for @invalidNumberPattern.
  ///
  /// In en, this message translates to:
  /// **'Only digits and * are allowed.'**
  String get invalidNumberPattern;

  /// No description provided for @numberPatternTooShort.
  ///
  /// In en, this message translates to:
  /// **'Pattern must contain at least 3 characters.'**
  String get numberPatternTooShort;

  /// No description provided for @allowedNumberSaved.
  ///
  /// In en, this message translates to:
  /// **'Allowed number saved successfully.'**
  String get allowedNumberSaved;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save.'**
  String get saveFailed;

  /// No description provided for @addAllowedNumberDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number that you want to exempt from call blocking rules.'**
  String get addAllowedNumberDescription;

  /// No description provided for @wildcardUsage.
  ///
  /// In en, this message translates to:
  /// **'Wildcard usage'**
  String get wildcardUsage;

  /// No description provided for @numberDescription.
  ///
  /// In en, this message translates to:
  /// **'Number description'**
  String get numberDescription;

  /// No description provided for @numberDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Family, Work, Important person'**
  String get numberDescriptionHint;

  /// No description provided for @saveNumber.
  ///
  /// In en, this message translates to:
  /// **'Save Number'**
  String get saveNumber;

  /// No description provided for @backupOptions.
  ///
  /// In en, this message translates to:
  /// **'Backup Options'**
  String get backupOptions;

  /// No description provided for @includeCallHistory.
  ///
  /// In en, this message translates to:
  /// **'Include call history'**
  String get includeCallHistory;

  /// No description provided for @includeCallHistoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Blocked call records will also be backed up.'**
  String get includeCallHistoryDescription;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @backupCompleted.
  ///
  /// In en, this message translates to:
  /// **'Backup completed successfully.'**
  String get backupCompleted;

  /// No description provided for @backupCancelled.
  ///
  /// In en, this message translates to:
  /// **'Backup cancelled.'**
  String get backupCancelled;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed'**
  String get backupFailed;

  /// No description provided for @restoreBackupConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Restore backup?'**
  String get restoreBackupConfirmation;

  /// No description provided for @restoreBackupWarning.
  ///
  /// In en, this message translates to:
  /// **'Existing blocking rules and allowed numbers will be replaced with the data in the backup. If the backup contains call history, it will also be replaced. This action cannot be undone. Do you want to continue?'**
  String get restoreBackupWarning;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored successfully.'**
  String get backupRestored;

  /// No description provided for @restoreCancelled.
  ///
  /// In en, this message translates to:
  /// **'Restore cancelled.'**
  String get restoreCancelled;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed'**
  String get restoreFailed;

  /// No description provided for @createBackupDescription.
  ///
  /// In en, this message translates to:
  /// **'Back up your rules and numbers.'**
  String get createBackupDescription;

  /// No description provided for @restoreBackupDescription.
  ///
  /// In en, this message translates to:
  /// **'Restore a previously created backup.'**
  String get restoreBackupDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'pt',
    'ru',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
