// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Accueil';

  @override
  String get rules => 'Règles de blocage';

  @override
  String get history => 'Appels bloqués';

  @override
  String get settings => 'Paramètres';

  @override
  String get allowedNumbers => 'Numéros autorisés';

  @override
  String get quickActions => 'Actions rapides';

  @override
  String get addRule => 'Ajouter une règle de blocage';

  @override
  String get addRuleSubtitle => 'Créer un nouveau modèle de numéro';

  @override
  String get addAllowedNumber => 'Ajouter un numéro';

  @override
  String get blockingRules => 'Règles de blocage';

  @override
  String get blockedCalls => 'Appels bloqués';

  @override
  String get allowedNumbersCount => 'Numéros autorisés';

  @override
  String get refresh => 'Actualiser';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get cancel => 'Annuler';

  @override
  String get edit => 'Modifier';

  @override
  String get search => 'Rechercher';

  @override
  String get all => 'Tout';

  @override
  String get active => 'Actif';

  @override
  String get inactive => 'Inactif';

  @override
  String get description => 'Description';

  @override
  String get countryRegion => 'Pays / Région';

  @override
  String get numberPattern => 'Modèle de numéro';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get dataManagement => 'GESTION DES DONNÉES';

  @override
  String get application => 'APPLICATION';

  @override
  String get createBackup => 'Créer une sauvegarde';

  @override
  String get restoreBackup => 'Restaurer une sauvegarde';

  @override
  String get about => 'À propos de l\'application';

  @override
  String get navigationHome => 'Accueil';

  @override
  String get navigationRules => 'Règles';

  @override
  String get navigationHistory => 'Historique';

  @override
  String get navigationSettings => 'Paramètres';

  @override
  String get permissionChecking => 'Vérification des autorisations...';

  @override
  String get contactsPermissionRequired =>
      'Autorisation d\'accès aux contacts requise';

  @override
  String get contactsPermissionDescription =>
      'L\'accès aux contacts doit être autorisé pour que le filtrage des appels fonctionne correctement sur les appareils à double SIM.';

  @override
  String get grantContactsPermission => 'Autoriser l\'accès aux contacts';

  @override
  String get phonePermissionRequired =>
      'Autorisation d\'accès à l\'état du téléphone requise';

  @override
  String get phonePermissionDescription =>
      'L\'autorisation d\'accès à l\'état du téléphone est nécessaire pour vérifier les informations d\'abonnement SIM sur les appareils à double SIM.';

  @override
  String get grantPhonePermission =>
      'Autoriser l\'accès à l\'état du téléphone';

  @override
  String get processing => 'Traitement en cours...';

  @override
  String get blockingEnabled => 'Blocage des appels activé';

  @override
  String get blockingEnabledDescription =>
      'L\'autorisation d\'accès aux contacts et le rôle de filtrage des appels Android sont activés.';

  @override
  String get blockingNotEnabled =>
      'Le blocage des appels n\'est pas encore activé';

  @override
  String get blockingNotEnabledDescription =>
      'L\'accès aux contacts est autorisé. Activez le rôle de filtrage des appels Android pour utiliser le blocage des appels.';

  @override
  String get enableBlocking => 'Activer le blocage des appels';

  @override
  String get addAllowedNumberSubtitle =>
      'Gérez vos numéros de confiance et excluez-les du blocage.';

  @override
  String get contactsExplanationTitle =>
      'Autorisation d\'accès aux contacts requise';

  @override
  String get contactsExplanation =>
      'CallBlocker a besoin d\'accéder aux contacts pour fonctionner correctement avec le filtrage des appels Android sur les appareils à double SIM.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get roleExplanationTitle => 'Activer le blocage des appels';

  @override
  String get roleExplanation =>
      'CallBlocker a besoin du rôle de filtrage des appels Android pour vérifier les appels entrants selon vos règles de blocage.';

  @override
  String get contactsPermissionGranted =>
      'L\'accès aux contacts a été autorisé.';

  @override
  String get contactsPermissionDenied =>
      'L\'accès aux contacts n\'a pas été autorisé.';

  @override
  String get phonePermissionGranted =>
      'L\'accès à l\'état du téléphone a été autorisé.';

  @override
  String get phonePermissionDenied =>
      'L\'accès à l\'état du téléphone n\'a pas été autorisé.';

  @override
  String get roleGranted => 'Le rôle de filtrage des appels a été activé.';

  @override
  String get roleDenied =>
      'Le rôle de filtrage des appels n\'a pas été accordé.';

  @override
  String get dataLoadError => 'Impossible de charger les données';

  @override
  String get permissionCheckError => 'Impossible de vérifier les autorisations';

  @override
  String get roleCheckError =>
      'Impossible de vérifier le rôle de filtrage des appels';

  @override
  String get permissionRequestError => 'Échec de la demande d\'autorisation';

  @override
  String get contactsPermissionError =>
      'Impossible d\'obtenir l\'autorisation d\'accès aux contacts';

  @override
  String get phonePermissionError =>
      'Impossible d\'obtenir l\'autorisation du téléphone';

  @override
  String get rulesSearchHint =>
      'Rechercher des règles, des numéros ou des descriptions...';

  @override
  String get noRulesYet => 'Aucune règle de blocage n\'a encore été ajoutée.';

  @override
  String get noMatchingRules =>
      'Aucune règle correspondant à votre recherche n\'a été trouvée.';

  @override
  String get noDescription => 'Aucune description';

  @override
  String selectedRules(int count) {
    return '$count règles sélectionnées';
  }

  @override
  String get clearSelection => 'Effacer la sélection';

  @override
  String get selectVisible => 'Sélectionner les éléments visibles';

  @override
  String get deselectVisible => 'Désélectionner les éléments visibles';

  @override
  String get enable => 'Activer';

  @override
  String get disable => 'Désactiver';

  @override
  String get bulkDelete => 'Suppression multiple';

  @override
  String bulkDeleteConfirmation(int count) {
    return '$count règles seront supprimées. Cette action est irréversible. Voulez-vous continuer ?';
  }

  @override
  String get ruleDeleted => 'Règle supprimée.';

  @override
  String rulesDeleted(int count) {
    return '$count règles supprimées.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return 'Le statut de $count règles a été mis à jour.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'Impossible de charger les règles : $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'Impossible de mettre à jour le statut : $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'Impossible de supprimer la règle : $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'Échec de la mise à jour multiple : $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'Échec de la suppression multiple : $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'Impossible de charger l\'historique des appels : $error';
  }

  @override
  String get unknownDate => 'Date inconnue';

  @override
  String get deleteCallTitle => 'Supprimer l\'enregistrement de l\'appel';

  @override
  String get deleteCallConfirmation =>
      'Voulez-vous supprimer cet enregistrement d\'appel bloqué ?';

  @override
  String get deleteAllHistoryTitle => 'Supprimer tout l\'historique';

  @override
  String get deleteAllHistoryConfirmation =>
      'Tous les enregistrements d\'appels bloqués seront définitivement supprimés. Êtes-vous sûr ?';

  @override
  String get callDeleted => 'Enregistrement de l\'appel supprimé.';

  @override
  String callDeleteError(Object error) {
    return 'Impossible de supprimer l\'enregistrement : $error';
  }

  @override
  String get allHistoryDeleted => 'Tout l\'historique des appels a été effacé.';

  @override
  String historyDeleteError(Object error) {
    return 'Impossible d\'effacer l\'historique : $error';
  }

  @override
  String get deleteAllHistory => 'Supprimer tout l\'historique';

  @override
  String get retry => 'Réessayer';

  @override
  String get noBlockedCalls => 'Aucun appel bloqué pour le moment.';

  @override
  String get unknownNumber => 'Numéro inconnu';

  @override
  String matchedRule(Object description) {
    return 'Règle : $description';
  }

  @override
  String get deleteRecord => 'Supprimer l\'enregistrement';

  @override
  String get patternEmpty => 'Le modèle de numéro ne peut pas être vide.';

  @override
  String get selectCountry => 'Veuillez sélectionner un pays.';

  @override
  String get invalidPattern =>
      'Seuls les chiffres et le caractère * sont autorisés.';

  @override
  String get patternTooShort =>
      'Le modèle doit contenir au moins 3 caractères.';

  @override
  String get ruleUpdated => 'Règle mise à jour avec succès.';

  @override
  String get ruleSaved => 'Règle enregistrée avec succès.';

  @override
  String get operationFailed => 'Impossible d\'effectuer l\'opération.';

  @override
  String get unexpectedError => 'Erreur inattendue';

  @override
  String get editBlockingRule => 'Modifier la règle de blocage';

  @override
  String get newBlockingRule => 'Nouvelle règle de blocage';

  @override
  String get editRuleDescription =>
      'Modifiez les informations de la règle de blocage existante.';

  @override
  String get createRuleDescription =>
      'Créez un modèle pour les numéros de téléphone que vous souhaitez bloquer.';

  @override
  String get wildcardDescription =>
      'Le symbole * représente n\'importe quel chiffre.';

  @override
  String get example => 'Exemple';

  @override
  String get ruleDescription => 'Description de la règle';

  @override
  String get ruleDescriptionHint => 'Par exemple : Appels indésirables';

  @override
  String get saveRule => 'Enregistrer la règle';

  @override
  String get numbersLoadError => 'Impossible de charger les numéros';

  @override
  String get allowedNumberDeleted => 'Numéro autorisé supprimé.';

  @override
  String get numberDeleteError => 'Impossible de supprimer le numéro';

  @override
  String get deleteAllNumbers => 'Supprimer tous les numéros';

  @override
  String get deleteAllNumbersConfirmation =>
      'Tous les numéros autorisés seront supprimés. Cette action est irréversible.';

  @override
  String get deleteAll => 'Tout supprimer';

  @override
  String get allAllowedNumbersDeleted =>
      'Tous les numéros autorisés ont été supprimés.';

  @override
  String get deleteNumber => 'Supprimer le numéro';

  @override
  String deleteNumberConfirmation(String description) {
    return 'Supprimer $description de la liste des numéros autorisés ?';
  }

  @override
  String get noAllowedNumbers => 'Aucun numéro autorisé pour le moment.';

  @override
  String get addTrustedNumbersDescription =>
      'Vous pouvez ajouter vos numéros de confiance.';

  @override
  String get allowedNumber => 'Numéro autorisé';

  @override
  String get numberPatternEmpty => 'Le modèle de numéro ne peut pas être vide.';

  @override
  String get countrySelectionRequired => 'Veuillez sélectionner un pays.';

  @override
  String get invalidNumberPattern =>
      'Seuls les chiffres et le caractère * sont autorisés.';

  @override
  String get numberPatternTooShort =>
      'Le modèle doit contenir au moins 3 caractères.';

  @override
  String get allowedNumberSaved => 'Numéro autorisé enregistré avec succès.';

  @override
  String get saveFailed => 'Échec de l\'enregistrement.';

  @override
  String get addAllowedNumberDescription =>
      'Saisissez un numéro de téléphone que vous souhaitez exclure des règles de blocage des appels.';

  @override
  String get wildcardUsage => 'Utilisation du caractère générique';

  @override
  String get numberDescription => 'Description du numéro';

  @override
  String get numberDescriptionHint =>
      'Exemple : Famille, Travail, Personne importante';

  @override
  String get saveNumber => 'Enregistrer le numéro';

  @override
  String get backupOptions => 'Options de sauvegarde';

  @override
  String get includeCallHistory => 'Inclure l\'historique des appels';

  @override
  String get includeCallHistoryDescription =>
      'Les enregistrements des appels bloqués seront également sauvegardés.';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get backupCompleted => 'Sauvegarde effectuée avec succès.';

  @override
  String get backupCancelled => 'Sauvegarde annulée.';

  @override
  String get backupFailed => 'Échec de la sauvegarde';

  @override
  String get restoreBackupConfirmation => 'Restaurer la sauvegarde ?';

  @override
  String get restoreBackupWarning =>
      'Les règles de blocage et les numéros autorisés existants seront remplacés par les données de la sauvegarde. Si celle-ci contient l\'historique des appels, il sera également remplacé. Cette action est irréversible. Voulez-vous continuer ?';

  @override
  String get backupRestored => 'Sauvegarde restaurée avec succès.';

  @override
  String get restoreCancelled => 'Restauration annulée.';

  @override
  String get restoreFailed => 'Échec de la restauration';

  @override
  String get createBackupDescription =>
      'Sauvegardez vos règles et vos numéros.';

  @override
  String get restoreBackupDescription =>
      'Restaurez une sauvegarde créée précédemment.';
}
