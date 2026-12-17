// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Inicio';

  @override
  String get rules => 'Reglas de bloqueo';

  @override
  String get history => 'Llamadas bloqueadas';

  @override
  String get settings => 'Configuración';

  @override
  String get allowedNumbers => 'Números permitidos';

  @override
  String get quickActions => 'Acciones rápidas';

  @override
  String get addRule => 'Agregar nueva regla de bloqueo';

  @override
  String get addRuleSubtitle => 'Crear un nuevo patrón de número';

  @override
  String get addAllowedNumber => 'Agregar número';

  @override
  String get blockingRules => 'Reglas de bloqueo';

  @override
  String get blockedCalls => 'Llamadas bloqueadas';

  @override
  String get allowedNumbersCount => 'Números permitidos';

  @override
  String get refresh => 'Actualizar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get edit => 'Editar';

  @override
  String get search => 'Buscar';

  @override
  String get all => 'Todos';

  @override
  String get active => 'Activo';

  @override
  String get inactive => 'Inactivo';

  @override
  String get description => 'Descripción';

  @override
  String get countryRegion => 'País / Región';

  @override
  String get numberPattern => 'Patrón de número';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get saving => 'Guardando...';

  @override
  String get dataManagement => 'GESTIÓN DE DATOS';

  @override
  String get application => 'APLICACIÓN';

  @override
  String get createBackup => 'Crear copia de seguridad';

  @override
  String get restoreBackup => 'Restaurar copia de seguridad';

  @override
  String get about => 'Acerca de la aplicación';

  @override
  String get navigationHome => 'Inicio';

  @override
  String get navigationRules => 'Reglas';

  @override
  String get navigationHistory => 'Historial';

  @override
  String get navigationSettings => 'Configuración';

  @override
  String get permissionChecking => 'Comprobando permisos...';

  @override
  String get contactsPermissionRequired =>
      'Se requiere permiso para acceder a los contactos';

  @override
  String get contactsPermissionDescription =>
      'El permiso de contactos es necesario para que el filtrado de llamadas funcione correctamente en dispositivos con doble SIM.';

  @override
  String get grantContactsPermission => 'Conceder permiso de contactos';

  @override
  String get phonePermissionRequired =>
      'Se requiere permiso de estado del teléfono';

  @override
  String get phonePermissionDescription =>
      'El permiso de estado del teléfono es necesario para consultar la información de las suscripciones SIM en dispositivos con doble SIM.';

  @override
  String get grantPhonePermission => 'Conceder permiso de estado del teléfono';

  @override
  String get processing => 'Procesando...';

  @override
  String get blockingEnabled => 'Bloqueo de llamadas activado';

  @override
  String get blockingEnabledDescription =>
      'El permiso de contactos y el rol de identificación de llamadas de Android están habilitados.';

  @override
  String get blockingNotEnabled =>
      'El bloqueo de llamadas aún no está activado';

  @override
  String get blockingNotEnabledDescription =>
      'Se ha concedido el permiso de contactos. Activa el rol de filtrado de llamadas de Android para utilizar el bloqueo de llamadas.';

  @override
  String get enableBlocking => 'Activar bloqueo de llamadas';

  @override
  String get addAllowedNumberSubtitle =>
      'Administra los números de confianza y exclúyelos del bloqueo.';

  @override
  String get contactsExplanationTitle => 'Se requiere permiso de contactos';

  @override
  String get contactsExplanation =>
      'CallBlocker necesita permiso de contactos para funcionar correctamente con el mecanismo de filtrado de llamadas de Android en dispositivos con doble SIM.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get notNow => 'Ahora no';

  @override
  String get roleExplanationTitle => 'Activar bloqueo de llamadas';

  @override
  String get roleExplanation =>
      'CallBlocker necesita el rol de filtrado de llamadas de Android para comprobar las llamadas entrantes según tus reglas de bloqueo.';

  @override
  String get contactsPermissionGranted =>
      'El permiso de contactos se ha habilitado correctamente.';

  @override
  String get contactsPermissionDenied =>
      'No se ha habilitado el permiso de contactos.';

  @override
  String get phonePermissionGranted =>
      'El permiso de estado del teléfono se ha habilitado correctamente.';

  @override
  String get phonePermissionDenied =>
      'No se ha habilitado el permiso de estado del teléfono.';

  @override
  String get roleGranted =>
      'El rol de filtrado de llamadas se ha habilitado correctamente.';

  @override
  String get roleDenied =>
      'No se ha habilitado el rol de filtrado de llamadas.';

  @override
  String get dataLoadError => 'No se pudieron cargar los datos';

  @override
  String get permissionCheckError => 'No se pudieron comprobar los permisos';

  @override
  String get roleCheckError =>
      'No se pudo comprobar el rol de filtrado de llamadas';

  @override
  String get permissionRequestError => 'No se pudo solicitar el permiso';

  @override
  String get contactsPermissionError =>
      'No se pudo obtener el permiso de contactos';

  @override
  String get phonePermissionError =>
      'No se pudo obtener el permiso de estado del teléfono';

  @override
  String get rulesSearchHint => 'Buscar reglas, números o descripciones...';

  @override
  String get noRulesYet =>
      'Todavía no se ha agregado ninguna regla de bloqueo.';

  @override
  String get noMatchingRules =>
      'No se encontraron reglas que coincidan con tu búsqueda.';

  @override
  String get noDescription => 'Sin descripción';

  @override
  String selectedRules(int count) {
    return '$count reglas seleccionadas';
  }

  @override
  String get clearSelection => 'Borrar selección';

  @override
  String get selectVisible => 'Seleccionar visibles';

  @override
  String get deselectVisible => 'Deseleccionar visibles';

  @override
  String get enable => 'Activar';

  @override
  String get disable => 'Desactivar';

  @override
  String get bulkDelete => 'Eliminar seleccionadas';

  @override
  String bulkDeleteConfirmation(int count) {
    return 'Se eliminarán $count reglas. Esta acción no se puede deshacer. ¿Deseas continuar?';
  }

  @override
  String get ruleDeleted => 'Regla eliminada.';

  @override
  String rulesDeleted(int count) {
    return '$count reglas eliminadas.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return 'Se actualizó el estado de $count reglas.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'No se pudieron cargar las reglas: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'No se pudo actualizar el estado: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'No se pudo eliminar la regla: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'No se pudo realizar la actualización masiva: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'No se pudieron eliminar las reglas seleccionadas: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'No se pudo cargar el historial de llamadas: $error';
  }

  @override
  String get unknownDate => 'Fecha desconocida';

  @override
  String get deleteCallTitle => 'Eliminar registro de llamada';

  @override
  String get deleteCallConfirmation =>
      '¿Deseas eliminar este registro de llamada bloqueada?';

  @override
  String get deleteAllHistoryTitle => 'Eliminar todo el historial';

  @override
  String get deleteAllHistoryConfirmation =>
      'Todos los registros de llamadas bloqueadas se eliminarán permanentemente. ¿Estás seguro?';

  @override
  String get callDeleted => 'Registro de llamada eliminado.';

  @override
  String callDeleteError(Object error) {
    return 'No se pudo eliminar el registro: $error';
  }

  @override
  String get allHistoryDeleted =>
      'Se ha borrado todo el historial de llamadas.';

  @override
  String historyDeleteError(Object error) {
    return 'No se pudo borrar el historial: $error';
  }

  @override
  String get deleteAllHistory => 'Eliminar todo el historial';

  @override
  String get retry => 'Reintentar';

  @override
  String get noBlockedCalls => 'Todavía no hay llamadas bloqueadas.';

  @override
  String get unknownNumber => 'Número desconocido';

  @override
  String matchedRule(Object description) {
    return 'Regla: $description';
  }

  @override
  String get deleteRecord => 'Eliminar registro';

  @override
  String get patternEmpty => 'El patrón de número no puede estar vacío.';

  @override
  String get selectCountry => 'Selecciona un país.';

  @override
  String get invalidPattern => 'Solo se permiten dígitos y el símbolo *.';

  @override
  String get patternTooShort =>
      'El patrón debe contener al menos 3 caracteres.';

  @override
  String get ruleUpdated => 'La regla se ha actualizado correctamente.';

  @override
  String get ruleSaved => 'La regla se ha guardado correctamente.';

  @override
  String get operationFailed => 'No se pudo completar la operación.';

  @override
  String get unexpectedError => 'Error inesperado';

  @override
  String get editBlockingRule => 'Editar regla de bloqueo';

  @override
  String get newBlockingRule => 'Nueva regla de bloqueo';

  @override
  String get editRuleDescription =>
      'Edita la información de la regla de bloqueo existente.';

  @override
  String get createRuleDescription =>
      'Crea un patrón para los números de teléfono que deseas bloquear.';

  @override
  String get wildcardDescription => 'El símbolo * representa cualquier dígito.';

  @override
  String get example => 'Ejemplo';

  @override
  String get ruleDescription => 'Descripción de la regla';

  @override
  String get ruleDescriptionHint => 'Por ejemplo: Llamadas no deseadas';

  @override
  String get saveRule => 'Guardar regla';

  @override
  String get numbersLoadError => 'No se pudieron cargar los números';

  @override
  String get allowedNumberDeleted => 'Número permitido eliminado.';

  @override
  String get numberDeleteError => 'No se pudo eliminar el número';

  @override
  String get deleteAllNumbers => 'Eliminar todos los números';

  @override
  String get deleteAllNumbersConfirmation =>
      'Se eliminarán todos los números permitidos. Esta acción no se puede deshacer.';

  @override
  String get deleteAll => 'Eliminar todo';

  @override
  String get allAllowedNumbersDeleted =>
      'Se han eliminado todos los números permitidos.';

  @override
  String get deleteNumber => 'Eliminar número';

  @override
  String deleteNumberConfirmation(String description) {
    return '¿Deseas eliminar $description de la lista de números permitidos?';
  }

  @override
  String get noAllowedNumbers => 'Todavía no hay números permitidos.';

  @override
  String get addTrustedNumbersDescription =>
      'Puedes agregar tus números de confianza.';

  @override
  String get allowedNumber => 'Número permitido';

  @override
  String get numberPatternEmpty => 'El patrón de número no puede estar vacío.';

  @override
  String get countrySelectionRequired => 'Selecciona un país.';

  @override
  String get invalidNumberPattern => 'Solo se permiten dígitos y el símbolo *.';

  @override
  String get numberPatternTooShort =>
      'El patrón debe contener al menos 3 caracteres.';

  @override
  String get allowedNumberSaved =>
      'El número permitido se ha guardado correctamente.';

  @override
  String get saveFailed => 'No se pudo guardar.';

  @override
  String get addAllowedNumberDescription =>
      'Introduce un número de teléfono que deseas excluir de las reglas de bloqueo de llamadas.';

  @override
  String get wildcardUsage => 'Uso del comodín';

  @override
  String get numberDescription => 'Descripción del número';

  @override
  String get numberDescriptionHint =>
      'Ejemplo: Familia, Trabajo, Persona importante';

  @override
  String get saveNumber => 'Guardar número';

  @override
  String get backupOptions => 'Opciones de copia de seguridad';

  @override
  String get includeCallHistory => 'Incluir historial de llamadas';

  @override
  String get includeCallHistoryDescription =>
      'También se incluirán en la copia de seguridad los registros de llamadas bloqueadas.';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get backupCompleted => 'Copia de seguridad creada correctamente.';

  @override
  String get backupCancelled => 'Se canceló la copia de seguridad.';

  @override
  String get backupFailed => 'Error al crear la copia de seguridad';

  @override
  String get restoreBackupConfirmation => '¿Restaurar copia de seguridad?';

  @override
  String get restoreBackupWarning =>
      'Las reglas de bloqueo y los números permitidos existentes se reemplazarán por los datos de la copia de seguridad. Si la copia incluye el historial de llamadas, también se reemplazará. Esta acción no se puede deshacer. ¿Deseas continuar?';

  @override
  String get backupRestored => 'Copia de seguridad restaurada correctamente.';

  @override
  String get restoreCancelled => 'Se canceló la restauración.';

  @override
  String get restoreFailed => 'Error al restaurar la copia de seguridad';

  @override
  String get createBackupDescription =>
      'Crea una copia de seguridad de tus reglas y números.';

  @override
  String get restoreBackupDescription =>
      'Restaura una copia de seguridad creada anteriormente.';
}
