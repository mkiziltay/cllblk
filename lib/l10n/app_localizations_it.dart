// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Home';

  @override
  String get rules => 'Regole di blocco';

  @override
  String get history => 'Chiamate bloccate';

  @override
  String get settings => 'Impostazioni';

  @override
  String get allowedNumbers => 'Numeri consentiti';

  @override
  String get quickActions => 'Azioni rapide';

  @override
  String get addRule => 'Aggiungi nuova regola di blocco';

  @override
  String get addRuleSubtitle => 'Crea un nuovo modello di numero';

  @override
  String get addAllowedNumber => 'Aggiungi numero';

  @override
  String get blockingRules => 'Regole di blocco';

  @override
  String get blockedCalls => 'Chiamate bloccate';

  @override
  String get allowedNumbersCount => 'Numeri consentiti';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get save => 'Salva';

  @override
  String get delete => 'Elimina';

  @override
  String get cancel => 'Annulla';

  @override
  String get edit => 'Modifica';

  @override
  String get search => 'Cerca';

  @override
  String get all => 'Tutti';

  @override
  String get active => 'Attivo';

  @override
  String get inactive => 'Inattivo';

  @override
  String get description => 'Descrizione';

  @override
  String get countryRegion => 'Paese / Regione';

  @override
  String get numberPattern => 'Schema del numero';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get saving => 'Salvataggio in corso...';

  @override
  String get dataManagement => 'GESTIONE DEI DATI';

  @override
  String get application => 'APPLICAZIONE';

  @override
  String get createBackup => 'Crea backup';

  @override
  String get restoreBackup => 'Ripristina backup';

  @override
  String get about => 'Informazioni sull\'applicazione';

  @override
  String get navigationHome => 'Home';

  @override
  String get navigationRules => 'Regole';

  @override
  String get navigationHistory => 'Cronologia';

  @override
  String get navigationSettings => 'Impostazioni';

  @override
  String get permissionChecking => 'Verifica dei permessi in corso...';

  @override
  String get contactsPermissionRequired =>
      'È necessario il permesso per accedere ai contatti';

  @override
  String get contactsPermissionDescription =>
      'Il permesso di accesso ai contatti è necessario per garantire il corretto funzionamento del filtraggio delle chiamate sui dispositivi dual SIM.';

  @override
  String get grantContactsPermission => 'Concedi il permesso per i contatti';

  @override
  String get phonePermissionRequired =>
      'È necessario il permesso sullo stato del telefono';

  @override
  String get phonePermissionDescription =>
      'Il permesso sullo stato del telefono è necessario per verificare le informazioni sulle SIM nei dispositivi dual SIM.';

  @override
  String get grantPhonePermission =>
      'Concedi il permesso sullo stato del telefono';

  @override
  String get processing => 'Elaborazione in corso...';

  @override
  String get blockingEnabled => 'Blocco delle chiamate attivato';

  @override
  String get blockingEnabledDescription =>
      'Il permesso per i contatti e il ruolo di screening delle chiamate di Android sono attivati.';

  @override
  String get blockingNotEnabled =>
      'Il blocco delle chiamate non è ancora attivato';

  @override
  String get blockingNotEnabledDescription =>
      'Il permesso per i contatti è stato concesso. Attiva il ruolo di screening delle chiamate di Android per utilizzare il blocco delle chiamate.';

  @override
  String get enableBlocking => 'Attiva il blocco delle chiamate';

  @override
  String get addAllowedNumberSubtitle =>
      'Gestisci i numeri attendibili ed escludili dal blocco.';

  @override
  String get contactsExplanationTitle =>
      'È necessario il permesso per i contatti';

  @override
  String get contactsExplanation =>
      'CallBlocker richiede il permesso di accesso ai contatti per funzionare correttamente con il sistema di screening delle chiamate di Android sui dispositivi dual SIM.';

  @override
  String get continueButton => 'Continua';

  @override
  String get notNow => 'Non ora';

  @override
  String get roleExplanationTitle => 'Attiva il blocco delle chiamate';

  @override
  String get roleExplanation =>
      'CallBlocker richiede il ruolo di screening delle chiamate di Android per verificare le chiamate in arrivo in base alle tue regole di blocco.';

  @override
  String get contactsPermissionGranted =>
      'Il permesso per i contatti è stato attivato correttamente.';

  @override
  String get contactsPermissionDenied =>
      'Il permesso per i contatti non è stato attivato.';

  @override
  String get phonePermissionGranted =>
      'Il permesso sullo stato del telefono è stato attivato correttamente.';

  @override
  String get phonePermissionDenied =>
      'Il permesso sullo stato del telefono non è stato attivato.';

  @override
  String get roleGranted =>
      'Il ruolo di screening delle chiamate è stato attivato correttamente.';

  @override
  String get roleDenied =>
      'Il ruolo di screening delle chiamate non è stato attivato.';

  @override
  String get dataLoadError => 'Impossibile caricare i dati';

  @override
  String get permissionCheckError => 'Impossibile verificare i permessi';

  @override
  String get roleCheckError =>
      'Impossibile verificare il ruolo di screening delle chiamate';

  @override
  String get permissionRequestError => 'Richiesta del permesso non riuscita';

  @override
  String get contactsPermissionError =>
      'Impossibile ottenere il permesso per i contatti';

  @override
  String get phonePermissionError =>
      'Impossibile ottenere il permesso sullo stato del telefono';

  @override
  String get rulesSearchHint => 'Cerca regole, numeri o descrizioni...';

  @override
  String get noRulesYet =>
      'Non è stata ancora aggiunta alcuna regola di blocco.';

  @override
  String get noMatchingRules => 'Nessuna regola corrisponde alla ricerca.';

  @override
  String get noDescription => 'Nessuna descrizione';

  @override
  String selectedRules(int count) {
    return '$count regole selezionate';
  }

  @override
  String get clearSelection => 'Cancella selezione';

  @override
  String get selectVisible => 'Seleziona elementi visibili';

  @override
  String get deselectVisible => 'Deseleziona elementi visibili';

  @override
  String get enable => 'Attiva';

  @override
  String get disable => 'Disattiva';

  @override
  String get bulkDelete => 'Elimina selezionate';

  @override
  String bulkDeleteConfirmation(int count) {
    return 'Verranno eliminate $count regole. Questa azione non può essere annullata. Vuoi continuare?';
  }

  @override
  String get ruleDeleted => 'Regola eliminata.';

  @override
  String rulesDeleted(int count) {
    return '$count regole eliminate.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return 'Stato aggiornato per $count regole.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'Impossibile caricare le regole: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'Impossibile aggiornare lo stato: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'Impossibile eliminare la regola: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'Aggiornamento multiplo non riuscito: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'Eliminazione multipla non riuscita: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'Impossibile caricare la cronologia delle chiamate: $error';
  }

  @override
  String get unknownDate => 'Data sconosciuta';

  @override
  String get deleteCallTitle => 'Elimina registro chiamata';

  @override
  String get deleteCallConfirmation =>
      'Vuoi eliminare questo registro di chiamata bloccata?';

  @override
  String get deleteAllHistoryTitle => 'Elimina tutta la cronologia';

  @override
  String get deleteAllHistoryConfirmation =>
      'Tutti i registri delle chiamate bloccate verranno eliminati definitivamente. Sei sicuro?';

  @override
  String get callDeleted => 'Registro della chiamata eliminato.';

  @override
  String callDeleteError(Object error) {
    return 'Impossibile eliminare il registro: $error';
  }

  @override
  String get allHistoryDeleted =>
      'Tutta la cronologia delle chiamate è stata eliminata.';

  @override
  String historyDeleteError(Object error) {
    return 'Impossibile eliminare la cronologia: $error';
  }

  @override
  String get deleteAllHistory => 'Elimina tutta la cronologia';

  @override
  String get retry => 'Riprova';

  @override
  String get noBlockedCalls => 'Non ci sono ancora chiamate bloccate.';

  @override
  String get unknownNumber => 'Numero sconosciuto';

  @override
  String matchedRule(Object description) {
    return 'Regola: $description';
  }

  @override
  String get deleteRecord => 'Elimina registro';

  @override
  String get patternEmpty => 'Lo schema del numero non può essere vuoto.';

  @override
  String get selectCountry => 'Seleziona un paese.';

  @override
  String get invalidPattern => 'Sono consentiti solo numeri e il simbolo *.';

  @override
  String get patternTooShort => 'Lo schema deve contenere almeno 3 caratteri.';

  @override
  String get ruleUpdated => 'Regola aggiornata correttamente.';

  @override
  String get ruleSaved => 'Regola salvata correttamente.';

  @override
  String get operationFailed => 'Impossibile completare l\'operazione.';

  @override
  String get unexpectedError => 'Errore imprevisto';

  @override
  String get editBlockingRule => 'Modifica regola di blocco';

  @override
  String get newBlockingRule => 'Nuova regola di blocco';

  @override
  String get editRuleDescription =>
      'Modifica le informazioni della regola di blocco esistente.';

  @override
  String get createRuleDescription =>
      'Crea uno schema per i numeri di telefono che desideri bloccare.';

  @override
  String get wildcardDescription => 'Il simbolo * rappresenta qualsiasi cifra.';

  @override
  String get example => 'Esempio';

  @override
  String get ruleDescription => 'Descrizione della regola';

  @override
  String get ruleDescriptionHint => 'Ad esempio: Chiamate indesiderate';

  @override
  String get saveRule => 'Salva regola';

  @override
  String get numbersLoadError => 'Impossibile caricare i numeri';

  @override
  String get allowedNumberDeleted => 'Numero consentito eliminato.';

  @override
  String get numberDeleteError => 'Impossibile eliminare il numero';

  @override
  String get deleteAllNumbers => 'Elimina tutti i numeri';

  @override
  String get deleteAllNumbersConfirmation =>
      'Tutti i numeri consentiti verranno eliminati. Questa azione non può essere annullata.';

  @override
  String get deleteAll => 'Elimina tutto';

  @override
  String get allAllowedNumbersDeleted =>
      'Tutti i numeri consentiti sono stati eliminati.';

  @override
  String get deleteNumber => 'Elimina numero';

  @override
  String deleteNumberConfirmation(String description) {
    return 'Vuoi rimuovere $description dall\'elenco dei numeri consentiti?';
  }

  @override
  String get noAllowedNumbers => 'Non ci sono ancora numeri consentiti.';

  @override
  String get addTrustedNumbersDescription =>
      'Puoi aggiungere i tuoi numeri attendibili.';

  @override
  String get allowedNumber => 'Numero consentito';

  @override
  String get numberPatternEmpty => 'Lo schema del numero non può essere vuoto.';

  @override
  String get countrySelectionRequired => 'Seleziona un paese.';

  @override
  String get invalidNumberPattern =>
      'Sono consentiti solo numeri e il simbolo *.';

  @override
  String get numberPatternTooShort =>
      'Lo schema deve contenere almeno 3 caratteri.';

  @override
  String get allowedNumberSaved => 'Numero consentito salvato correttamente.';

  @override
  String get saveFailed => 'Salvataggio non riuscito.';

  @override
  String get addAllowedNumberDescription =>
      'Inserisci un numero di telefono che desideri escludere dalle regole di blocco delle chiamate.';

  @override
  String get wildcardUsage => 'Utilizzo del carattere jolly';

  @override
  String get numberDescription => 'Descrizione del numero';

  @override
  String get numberDescriptionHint =>
      'Esempio: Famiglia, Lavoro, Persona importante';

  @override
  String get saveNumber => 'Salva numero';

  @override
  String get backupOptions => 'Opzioni di backup';

  @override
  String get includeCallHistory => 'Includi cronologia delle chiamate';

  @override
  String get includeCallHistoryDescription =>
      'Anche i registri delle chiamate bloccate verranno inclusi nel backup.';

  @override
  String get continueLabel => 'Continua';

  @override
  String get backupCompleted => 'Backup completato correttamente.';

  @override
  String get backupCancelled => 'Backup annullato.';

  @override
  String get backupFailed => 'Backup non riuscito';

  @override
  String get restoreBackupConfirmation => 'Ripristinare il backup?';

  @override
  String get restoreBackupWarning =>
      'Le regole di blocco e i numeri consentiti esistenti verranno sostituiti con i dati del backup. Se il backup contiene la cronologia delle chiamate, anche questa verrà sostituita. Questa azione non può essere annullata. Vuoi continuare?';

  @override
  String get backupRestored => 'Backup ripristinato correttamente.';

  @override
  String get restoreCancelled => 'Ripristino annullato.';

  @override
  String get restoreFailed => 'Ripristino del backup non riuscito';

  @override
  String get createBackupDescription =>
      'Crea un backup delle tue regole e dei tuoi numeri.';

  @override
  String get restoreBackupDescription =>
      'Ripristina un backup creato in precedenza.';
}
