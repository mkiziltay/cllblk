// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Startseite';

  @override
  String get rules => 'Sperrregeln';

  @override
  String get history => 'Blockierte Anrufe';

  @override
  String get settings => 'Einstellungen';

  @override
  String get allowedNumbers => 'Erlaubte Nummern';

  @override
  String get quickActions => 'Schnellaktionen';

  @override
  String get addRule => 'Neue Sperrregel hinzufügen';

  @override
  String get addRuleSubtitle => 'Neues Nummernmuster erstellen';

  @override
  String get addAllowedNumber => 'Nummer hinzufügen';

  @override
  String get blockingRules => 'Sperrregeln';

  @override
  String get blockedCalls => 'Blockierte Anrufe';

  @override
  String get allowedNumbersCount => 'Erlaubte Nummern';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get search => 'Suchen';

  @override
  String get all => 'Alle';

  @override
  String get active => 'Aktiv';

  @override
  String get inactive => 'Inaktiv';

  @override
  String get description => 'Beschreibung';

  @override
  String get countryRegion => 'Land / Region';

  @override
  String get numberPattern => 'Nummernmuster';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get saving => 'Wird gespeichert...';

  @override
  String get dataManagement => 'DATENVERWALTUNG';

  @override
  String get application => 'ANWENDUNG';

  @override
  String get createBackup => 'Backup erstellen';

  @override
  String get restoreBackup => 'Backup wiederherstellen';

  @override
  String get about => 'Über die Anwendung';

  @override
  String get navigationHome => 'Startseite';

  @override
  String get navigationRules => 'Regeln';

  @override
  String get navigationHistory => 'Verlauf';

  @override
  String get navigationSettings => 'Einstellungen';

  @override
  String get permissionChecking => 'Berechtigungen werden überprüft...';

  @override
  String get contactsPermissionRequired => 'Kontakte-Berechtigung erforderlich';

  @override
  String get contactsPermissionDescription =>
      'Damit die Anruffilterung auf Dual-SIM-Geräten korrekt funktioniert, müssen Sie den Zugriff auf Ihre Kontakte erlauben.';

  @override
  String get grantContactsPermission => 'Kontakte-Berechtigung erteilen';

  @override
  String get phonePermissionRequired =>
      'Telefonstatus-Berechtigung erforderlich';

  @override
  String get phonePermissionDescription =>
      'Um SIM-Abonnementinformationen auf Dual-SIM-Geräten zu überprüfen, müssen Sie den Zugriff auf den Telefonstatus erlauben.';

  @override
  String get grantPhonePermission => 'Telefonstatus-Berechtigung erteilen';

  @override
  String get processing => 'Wird verarbeitet...';

  @override
  String get blockingEnabled => 'Anrufsperre aktiviert';

  @override
  String get blockingEnabledDescription =>
      'Kontakte-Berechtigung und Android-Anruffilterrolle sind aktiviert.';

  @override
  String get blockingNotEnabled => 'Anrufsperre ist noch nicht aktiviert';

  @override
  String get blockingNotEnabledDescription =>
      'Die Kontakte-Berechtigung wurde erteilt. Aktivieren Sie die Android-Anruffilterrolle, um die Anrufsperre zu verwenden.';

  @override
  String get enableBlocking => 'Anrufsperre aktivieren';

  @override
  String get addAllowedNumberSubtitle =>
      'Verwalten Sie vertrauenswürdige Nummern und nehmen Sie sie von der Sperre aus.';

  @override
  String get contactsExplanationTitle => 'Kontakte-Berechtigung erforderlich';

  @override
  String get contactsExplanation =>
      'CallBlocker benötigt die Kontakte-Berechtigung, damit die Anruffilterung auf Dual-SIM-Geräten korrekt funktioniert.';

  @override
  String get continueButton => 'Weiter';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get roleExplanationTitle => 'Anrufsperre aktivieren';

  @override
  String get roleExplanation =>
      'CallBlocker benötigt die Android-Anruffilterrolle, um eingehende Anrufe anhand Ihrer Sperrregeln zu überprüfen.';

  @override
  String get contactsPermissionGranted =>
      'Kontakte-Berechtigung erfolgreich erteilt.';

  @override
  String get contactsPermissionDenied =>
      'Kontakte-Berechtigung wurde nicht erteilt.';

  @override
  String get phonePermissionGranted =>
      'Telefonstatus-Berechtigung erfolgreich erteilt.';

  @override
  String get phonePermissionDenied =>
      'Telefonstatus-Berechtigung wurde nicht erteilt.';

  @override
  String get roleGranted => 'Anruffilterrolle erfolgreich aktiviert.';

  @override
  String get roleDenied => 'Anruffilterrolle wurde nicht erteilt.';

  @override
  String get dataLoadError => 'Daten konnten nicht geladen werden';

  @override
  String get permissionCheckError =>
      'Berechtigungen konnten nicht überprüft werden';

  @override
  String get roleCheckError => 'Anruffilterrolle konnte nicht überprüft werden';

  @override
  String get permissionRequestError => 'Berechtigungsanfrage fehlgeschlagen';

  @override
  String get contactsPermissionError =>
      'Kontakte-Berechtigung konnte nicht erteilt werden';

  @override
  String get phonePermissionError =>
      'Telefon-Berechtigung konnte nicht erteilt werden';

  @override
  String get rulesSearchHint => 'Regeln, Nummern oder Beschreibungen suchen...';

  @override
  String get noRulesYet => 'Es wurden noch keine Sperrregeln hinzugefügt.';

  @override
  String get noMatchingRules => 'Keine passenden Regeln gefunden.';

  @override
  String get noDescription => 'Keine Beschreibung';

  @override
  String selectedRules(int count) {
    return '$count Regeln ausgewählt';
  }

  @override
  String get clearSelection => 'Auswahl aufheben';

  @override
  String get selectVisible => 'Sichtbare auswählen';

  @override
  String get deselectVisible => 'Sichtbare abwählen';

  @override
  String get enable => 'Aktivieren';

  @override
  String get disable => 'Deaktivieren';

  @override
  String get bulkDelete => 'Mehrere löschen';

  @override
  String bulkDeleteConfirmation(int count) {
    return '$count Regeln werden gelöscht. Dieser Vorgang kann nicht rückgängig gemacht werden. Möchten Sie fortfahren?';
  }

  @override
  String get ruleDeleted => 'Regel gelöscht.';

  @override
  String rulesDeleted(int count) {
    return '$count Regeln gelöscht.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return '$count Regelstatus aktualisiert.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'Regeln konnten nicht geladen werden: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'Status konnte nicht aktualisiert werden: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'Regel konnte nicht gelöscht werden: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'Massenaktualisierung fehlgeschlagen: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'Massenlöschung fehlgeschlagen: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'Anrufverlauf konnte nicht geladen werden: $error';
  }

  @override
  String get unknownDate => 'Unbekanntes Datum';

  @override
  String get deleteCallTitle => 'Anrufeintrag löschen';

  @override
  String get deleteCallConfirmation =>
      'Möchten Sie diesen blockierten Anrufeintrag löschen?';

  @override
  String get deleteAllHistoryTitle => 'Gesamten Verlauf löschen';

  @override
  String get deleteAllHistoryConfirmation =>
      'Alle blockierten Anrufeinträge werden dauerhaft gelöscht. Sind Sie sicher?';

  @override
  String get callDeleted => 'Anrufeintrag gelöscht.';

  @override
  String callDeleteError(Object error) {
    return 'Eintrag konnte nicht gelöscht werden: $error';
  }

  @override
  String get allHistoryDeleted => 'Der gesamte Anrufverlauf wurde gelöscht.';

  @override
  String historyDeleteError(Object error) {
    return 'Verlauf konnte nicht gelöscht werden: $error';
  }

  @override
  String get deleteAllHistory => 'Gesamten Verlauf löschen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get noBlockedCalls => 'Es gibt noch keine blockierten Anrufe.';

  @override
  String get unknownNumber => 'Unbekannte Nummer';

  @override
  String matchedRule(Object description) {
    return 'Regel: $description';
  }

  @override
  String get deleteRecord => 'Eintrag löschen';

  @override
  String get patternEmpty => 'Das Nummernmuster darf nicht leer sein.';

  @override
  String get selectCountry => 'Bitte wählen Sie ein Land aus.';

  @override
  String get invalidPattern => 'Nur Ziffern und * sind erlaubt.';

  @override
  String get patternTooShort =>
      'Das Muster muss mindestens 3 Zeichen enthalten.';

  @override
  String get ruleUpdated => 'Regel erfolgreich aktualisiert.';

  @override
  String get ruleSaved => 'Regel erfolgreich gespeichert.';

  @override
  String get operationFailed =>
      'Der Vorgang konnte nicht abgeschlossen werden.';

  @override
  String get unexpectedError => 'Unerwarteter Fehler';

  @override
  String get editBlockingRule => 'Sperrregel bearbeiten';

  @override
  String get newBlockingRule => 'Neue Sperrregel';

  @override
  String get editRuleDescription =>
      'Bearbeiten Sie die Informationen der bestehenden Sperrregel.';

  @override
  String get createRuleDescription =>
      'Erstellen Sie ein Nummernmuster für die Telefonnummern, die Sie sperren möchten.';

  @override
  String get wildcardDescription =>
      'Das Symbol * steht für eine beliebige Ziffer.';

  @override
  String get example => 'Beispiel';

  @override
  String get ruleDescription => 'Regelbeschreibung';

  @override
  String get ruleDescriptionHint => 'Zum Beispiel: Unerwünschte Anrufe';

  @override
  String get saveRule => 'Regel speichern';

  @override
  String get numbersLoadError => 'Nummern konnten nicht geladen werden';

  @override
  String get allowedNumberDeleted => 'Erlaubte Nummer gelöscht.';

  @override
  String get numberDeleteError => 'Nummer konnte nicht gelöscht werden';

  @override
  String get deleteAllNumbers => 'Alle Nummern löschen';

  @override
  String get deleteAllNumbersConfirmation =>
      'Alle erlaubten Nummern werden gelöscht. Dieser Vorgang kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAll => 'Alle löschen';

  @override
  String get allAllowedNumbersDeleted =>
      'Alle erlaubten Nummern wurden gelöscht.';

  @override
  String get deleteNumber => 'Nummer löschen';

  @override
  String deleteNumberConfirmation(String description) {
    return '$description aus der Liste der erlaubten Nummern entfernen?';
  }

  @override
  String get noAllowedNumbers => 'Es gibt noch keine erlaubten Nummern.';

  @override
  String get addTrustedNumbersDescription =>
      'Sie können Ihre vertrauenswürdigen Nummern hinzufügen.';

  @override
  String get allowedNumber => 'Erlaubte Nummer';

  @override
  String get numberPatternEmpty => 'Das Nummernmuster darf nicht leer sein.';

  @override
  String get countrySelectionRequired => 'Bitte wählen Sie ein Land aus.';

  @override
  String get invalidNumberPattern => 'Nur Ziffern und * sind erlaubt.';

  @override
  String get numberPatternTooShort =>
      'Das Muster muss mindestens 3 Zeichen enthalten.';

  @override
  String get allowedNumberSaved => 'Erlaubte Nummer erfolgreich gespeichert.';

  @override
  String get saveFailed => 'Speichern fehlgeschlagen.';

  @override
  String get addAllowedNumberDescription =>
      'Geben Sie eine Telefonnummer ein, die von Ihren Anrufsperrregeln ausgenommen werden soll.';

  @override
  String get wildcardUsage => 'Platzhalter verwenden';

  @override
  String get numberDescription => 'Nummernbeschreibung';

  @override
  String get numberDescriptionHint =>
      'Beispiel: Familie, Arbeit, wichtige Person';

  @override
  String get saveNumber => 'Nummer speichern';

  @override
  String get backupOptions => 'Backup-Optionen';

  @override
  String get includeCallHistory => 'Anrufverlauf einschließen';

  @override
  String get includeCallHistoryDescription =>
      'Blockierte Anrufeinträge werden ebenfalls gesichert.';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get backupCompleted => 'Backup erfolgreich erstellt.';

  @override
  String get backupCancelled => 'Backup abgebrochen.';

  @override
  String get backupFailed => 'Backup fehlgeschlagen';

  @override
  String get restoreBackupConfirmation => 'Backup wiederherstellen?';

  @override
  String get restoreBackupWarning =>
      'Bestehende Sperrregeln und erlaubte Nummern werden durch die Daten im Backup ersetzt. Wenn das Backup einen Anrufverlauf enthält, wird auch dieser ersetzt. Dieser Vorgang kann nicht rückgängig gemacht werden. Möchten Sie fortfahren?';

  @override
  String get backupRestored => 'Backup erfolgreich wiederhergestellt.';

  @override
  String get restoreCancelled => 'Wiederherstellung abgebrochen.';

  @override
  String get restoreFailed => 'Wiederherstellung fehlgeschlagen';

  @override
  String get createBackupDescription => 'Sichern Sie Ihre Regeln und Nummern.';

  @override
  String get restoreBackupDescription =>
      'Stellen Sie ein zuvor erstelltes Backup wieder her.';
}
