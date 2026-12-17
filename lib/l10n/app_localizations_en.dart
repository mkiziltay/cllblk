// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Home';

  @override
  String get rules => 'Blocking Rules';

  @override
  String get history => 'Blocked Calls';

  @override
  String get settings => 'Settings';

  @override
  String get allowedNumbers => 'Allowed Numbers';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get addRule => 'Add New Blocking Rule';

  @override
  String get addRuleSubtitle => 'Create a new number pattern';

  @override
  String get addAllowedNumber => 'Add Number';

  @override
  String get blockingRules => 'Blocking Rules';

  @override
  String get blockedCalls => 'Blocked Calls';

  @override
  String get allowedNumbersCount => 'Allowed Numbers';

  @override
  String get refresh => 'Refresh';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get edit => 'Edit';

  @override
  String get search => 'Search';

  @override
  String get all => 'All';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get description => 'Description';

  @override
  String get countryRegion => 'Country / Region';

  @override
  String get numberPattern => 'Number Pattern';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get saving => 'Saving...';

  @override
  String get dataManagement => 'DATA MANAGEMENT';

  @override
  String get application => 'APPLICATION';

  @override
  String get createBackup => 'Create Backup';

  @override
  String get restoreBackup => 'Restore Backup';

  @override
  String get about => 'About Application';

  @override
  String get navigationHome => 'Home';

  @override
  String get navigationRules => 'Rules';

  @override
  String get navigationHistory => 'History';

  @override
  String get navigationSettings => 'Settings';

  @override
  String get permissionChecking => 'Checking permissions...';

  @override
  String get contactsPermissionRequired => 'Contacts permission required';

  @override
  String get contactsPermissionDescription =>
      'Contacts permission is required for call filtering to work correctly on dual-SIM devices.';

  @override
  String get grantContactsPermission => 'Grant Contacts Permission';

  @override
  String get phonePermissionRequired => 'Phone state permission required';

  @override
  String get phonePermissionDescription =>
      'Phone state permission is required to check SIM subscription information on dual-SIM devices.';

  @override
  String get grantPhonePermission => 'Grant Phone State Permission';

  @override
  String get processing => 'Processing...';

  @override
  String get blockingEnabled => 'Call blocking enabled';

  @override
  String get blockingEnabledDescription =>
      'Contacts permission and Android call screening role are enabled.';

  @override
  String get blockingNotEnabled => 'Call blocking is not enabled yet';

  @override
  String get blockingNotEnabledDescription =>
      'Contacts permission is granted. Enable the Android call screening role to use call blocking.';

  @override
  String get enableBlocking => 'Enable Call Blocking';

  @override
  String get addAllowedNumberSubtitle =>
      'Manage trusted numbers and exempt them from blocking.';

  @override
  String get contactsExplanationTitle => 'Contacts permission required';

  @override
  String get contactsExplanation =>
      'CallBlocker needs Contacts permission to work correctly with Android\'s call screening mechanism on dual-SIM devices.';

  @override
  String get continueButton => 'Continue';

  @override
  String get notNow => 'Not now';

  @override
  String get roleExplanationTitle => 'Enable call blocking';

  @override
  String get roleExplanation =>
      'CallBlocker needs the Android call screening role to check incoming calls against your blocking rules.';

  @override
  String get contactsPermissionGranted =>
      'Contacts permission enabled successfully.';

  @override
  String get contactsPermissionDenied => 'Contacts permission was not enabled.';

  @override
  String get phonePermissionGranted =>
      'Phone state permission enabled successfully.';

  @override
  String get phonePermissionDenied => 'Phone state permission was not enabled.';

  @override
  String get roleGranted => 'Call screening role enabled successfully.';

  @override
  String get roleDenied => 'Call screening role was not enabled.';

  @override
  String get dataLoadError => 'Failed to load data';

  @override
  String get permissionCheckError => 'Failed to check permissions';

  @override
  String get roleCheckError => 'Failed to check call screening role';

  @override
  String get permissionRequestError => 'Permission request failed';

  @override
  String get contactsPermissionError =>
      'Failed to obtain Contacts State permission';

  @override
  String get phonePermissionError => 'Failed to obtain Phone State permission';

  @override
  String get rulesSearchHint => 'Search rules, numbers or descriptions...';

  @override
  String get noRulesYet => 'No blocking rules have been added yet.';

  @override
  String get noMatchingRules => 'No rules matching your search were found.';

  @override
  String get noDescription => 'No description';

  @override
  String selectedRules(int count) {
    return '$count rules selected';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get selectVisible => 'Select visible';

  @override
  String get deselectVisible => 'Deselect visible';

  @override
  String get enable => 'Enable';

  @override
  String get disable => 'Disable';

  @override
  String get bulkDelete => 'Bulk Delete';

  @override
  String bulkDeleteConfirmation(int count) {
    return '$count rules will be deleted. This action cannot be undone. Do you want to continue?';
  }

  @override
  String get ruleDeleted => 'Rule deleted.';

  @override
  String rulesDeleted(int count) {
    return '$count rules deleted.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return '$count Status updated for rules.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'Failed to load rules: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'Failed to update status: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'Failed to delete rule: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'Bulk update failed: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'Bulk delete failed: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'Failed to load call history: $error';
  }

  @override
  String get unknownDate => 'Unknown date';

  @override
  String get deleteCallTitle => 'Delete call record';

  @override
  String get deleteCallConfirmation =>
      'Do you want to delete this blocked call record?';

  @override
  String get deleteAllHistoryTitle => 'Delete all history';

  @override
  String get deleteAllHistoryConfirmation =>
      'All blocked call records will be permanently deleted. Are you sure?';

  @override
  String get callDeleted => 'Call record deleted.';

  @override
  String callDeleteError(Object error) {
    return 'Failed to delete record: $error';
  }

  @override
  String get allHistoryDeleted => 'All call history has been cleared.';

  @override
  String historyDeleteError(Object error) {
    return 'Failed to clear history: $error';
  }

  @override
  String get deleteAllHistory => 'Delete all history';

  @override
  String get retry => 'Retry';

  @override
  String get noBlockedCalls => 'There are no blocked calls yet.';

  @override
  String get unknownNumber => 'Unknown number';

  @override
  String matchedRule(Object description) {
    return 'Rule: $description';
  }

  @override
  String get deleteRecord => 'Delete record';

  @override
  String get patternEmpty => 'Number pattern cannot be empty.';

  @override
  String get selectCountry => 'Please select a country.';

  @override
  String get invalidPattern => 'Only digits and * are allowed.';

  @override
  String get patternTooShort =>
      'The pattern must contain at least 3 characters.';

  @override
  String get ruleUpdated => 'Rule updated successfully.';

  @override
  String get ruleSaved => 'Rule saved successfully.';

  @override
  String get operationFailed => 'The operation could not be completed.';

  @override
  String get unexpectedError => 'Unexpected error';

  @override
  String get editBlockingRule => 'Edit Blocking Rule';

  @override
  String get newBlockingRule => 'New Blocking Rule';

  @override
  String get editRuleDescription =>
      'Edit the information of the existing blocking rule.';

  @override
  String get createRuleDescription =>
      'Create a pattern for the phone numbers you want to block.';

  @override
  String get wildcardDescription => 'The * symbol represents any digit.';

  @override
  String get example => 'Example';

  @override
  String get ruleDescription => 'Rule description';

  @override
  String get ruleDescriptionHint => 'For example: Unwanted calls';

  @override
  String get saveRule => 'Save Rule';

  @override
  String get numbersLoadError => 'Failed to load numbers';

  @override
  String get allowedNumberDeleted => 'Allowed number deleted.';

  @override
  String get numberDeleteError => 'Failed to delete number';

  @override
  String get deleteAllNumbers => 'Delete all numbers';

  @override
  String get deleteAllNumbersConfirmation =>
      'All allowed numbers will be deleted. This action cannot be undone.';

  @override
  String get deleteAll => 'Delete All';

  @override
  String get allAllowedNumbersDeleted =>
      'All allowed numbers have been deleted.';

  @override
  String get deleteNumber => 'Delete number';

  @override
  String deleteNumberConfirmation(String description) {
    return 'Remove $description from the allowed numbers list?';
  }

  @override
  String get noAllowedNumbers => 'There are no allowed numbers yet.';

  @override
  String get addTrustedNumbersDescription =>
      'You can add your trusted numbers.';

  @override
  String get allowedNumber => 'Allowed number';

  @override
  String get numberPatternEmpty => 'Number pattern cannot be empty.';

  @override
  String get countrySelectionRequired => 'Please select a country.';

  @override
  String get invalidNumberPattern => 'Only digits and * are allowed.';

  @override
  String get numberPatternTooShort =>
      'Pattern must contain at least 3 characters.';

  @override
  String get allowedNumberSaved => 'Allowed number saved successfully.';

  @override
  String get saveFailed => 'Failed to save.';

  @override
  String get addAllowedNumberDescription =>
      'Enter a phone number that you want to exempt from call blocking rules.';

  @override
  String get wildcardUsage => 'Wildcard usage';

  @override
  String get numberDescription => 'Number description';

  @override
  String get numberDescriptionHint => 'Example: Family, Work, Important person';

  @override
  String get saveNumber => 'Save Number';

  @override
  String get backupOptions => 'Backup Options';

  @override
  String get includeCallHistory => 'Include call history';

  @override
  String get includeCallHistoryDescription =>
      'Blocked call records will also be backed up.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get backupCompleted => 'Backup completed successfully.';

  @override
  String get backupCancelled => 'Backup cancelled.';

  @override
  String get backupFailed => 'Backup failed';

  @override
  String get restoreBackupConfirmation => 'Restore backup?';

  @override
  String get restoreBackupWarning =>
      'Existing blocking rules and allowed numbers will be replaced with the data in the backup. If the backup contains call history, it will also be replaced. This action cannot be undone. Do you want to continue?';

  @override
  String get backupRestored => 'Backup restored successfully.';

  @override
  String get restoreCancelled => 'Restore cancelled.';

  @override
  String get restoreFailed => 'Restore failed';

  @override
  String get createBackupDescription => 'Back up your rules and numbers.';

  @override
  String get restoreBackupDescription => 'Restore a previously created backup.';
}
