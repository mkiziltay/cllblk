// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Главная';

  @override
  String get rules => 'Правила блокировки';

  @override
  String get history => 'Заблокированные вызовы';

  @override
  String get settings => 'Настройки';

  @override
  String get allowedNumbers => 'Разрешённые номера';

  @override
  String get quickActions => 'Быстрые действия';

  @override
  String get addRule => 'Добавить новое правило блокировки';

  @override
  String get addRuleSubtitle => 'Создать новый шаблон номера';

  @override
  String get addAllowedNumber => 'Добавить номер';

  @override
  String get blockingRules => 'Правила блокировки';

  @override
  String get blockedCalls => 'Заблокированные вызовы';

  @override
  String get allowedNumbersCount => 'Разрешённые номера';

  @override
  String get refresh => 'Обновить';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get cancel => 'Отмена';

  @override
  String get edit => 'Изменить';

  @override
  String get search => 'Поиск';

  @override
  String get all => 'Все';

  @override
  String get active => 'Активно';

  @override
  String get inactive => 'Неактивно';

  @override
  String get description => 'Описание';

  @override
  String get countryRegion => 'Страна / Регион';

  @override
  String get numberPattern => 'Шаблон номера';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get saving => 'Сохранение...';

  @override
  String get dataManagement => 'УПРАВЛЕНИЕ ДАННЫМИ';

  @override
  String get application => 'ПРИЛОЖЕНИЕ';

  @override
  String get createBackup => 'Создать резервную копию';

  @override
  String get restoreBackup => 'Восстановить резервную копию';

  @override
  String get about => 'О приложении';

  @override
  String get navigationHome => 'Главная';

  @override
  String get navigationRules => 'Правила';

  @override
  String get navigationHistory => 'История';

  @override
  String get navigationSettings => 'Настройки';

  @override
  String get permissionChecking => 'Проверка разрешений...';

  @override
  String get contactsPermissionRequired =>
      'Требуется разрешение на доступ к контактам';

  @override
  String get contactsPermissionDescription =>
      'Разрешение на доступ к контактам необходимо для правильной работы фильтрации вызовов на устройствах с двумя SIM-картами.';

  @override
  String get grantContactsPermission => 'Разрешить доступ к контактам';

  @override
  String get phonePermissionRequired =>
      'Требуется разрешение на доступ к состоянию телефона';

  @override
  String get phonePermissionDescription =>
      'Разрешение на доступ к состоянию телефона необходимо для проверки информации о SIM-картах на устройствах с двумя SIM-картами.';

  @override
  String get grantPhonePermission => 'Разрешить доступ к состоянию телефона';

  @override
  String get processing => 'Обработка...';

  @override
  String get blockingEnabled => 'Блокировка вызовов включена';

  @override
  String get blockingEnabledDescription =>
      'Разрешение на доступ к контактам и роль фильтрации вызовов Android включены.';

  @override
  String get blockingNotEnabled => 'Блокировка вызовов ещё не включена';

  @override
  String get blockingNotEnabledDescription =>
      'Разрешение на доступ к контактам предоставлено. Включите роль фильтрации вызовов Android, чтобы использовать блокировку вызовов.';

  @override
  String get enableBlocking => 'Включить блокировку вызовов';

  @override
  String get addAllowedNumberSubtitle =>
      'Управляйте доверенными номерами и исключайте их из блокировки.';

  @override
  String get contactsExplanationTitle =>
      'Требуется разрешение на доступ к контактам';

  @override
  String get contactsExplanation =>
      'Для правильной работы с механизмом фильтрации вызовов Android на устройствах с двумя SIM-картами CallBlocker необходим доступ к контактам.';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get roleExplanationTitle => 'Включить блокировку вызовов';

  @override
  String get roleExplanation =>
      'CallBlocker необходима роль фильтрации вызовов Android, чтобы проверять входящие вызовы в соответствии с вашими правилами блокировки.';

  @override
  String get contactsPermissionGranted =>
      'Доступ к контактам успешно разрешён.';

  @override
  String get contactsPermissionDenied => 'Доступ к контактам не был разрешён.';

  @override
  String get phonePermissionGranted =>
      'Доступ к состоянию телефона успешно разрешён.';

  @override
  String get phonePermissionDenied =>
      'Доступ к состоянию телефона не был разрешён.';

  @override
  String get roleGranted => 'Роль фильтрации вызовов успешно включена.';

  @override
  String get roleDenied => 'Роль фильтрации вызовов не была включена.';

  @override
  String get dataLoadError => 'Не удалось загрузить данные';

  @override
  String get permissionCheckError => 'Не удалось проверить разрешения';

  @override
  String get roleCheckError => 'Не удалось проверить роль фильтрации вызовов';

  @override
  String get permissionRequestError => 'Не удалось запросить разрешение';

  @override
  String get contactsPermissionError =>
      'Не удалось получить разрешение на доступ к контактам';

  @override
  String get phonePermissionError =>
      'Не удалось получить разрешение на доступ к состоянию телефона';

  @override
  String get rulesSearchHint => 'Поиск правил, номеров или описаний...';

  @override
  String get noRulesYet => 'Правила блокировки ещё не добавлены.';

  @override
  String get noMatchingRules =>
      'Правила, соответствующие вашему запросу, не найдены.';

  @override
  String get noDescription => 'Без описания';

  @override
  String selectedRules(int count) {
    return 'Выбрано правил: $count';
  }

  @override
  String get clearSelection => 'Снять выделение';

  @override
  String get selectVisible => 'Выбрать видимые';

  @override
  String get deselectVisible => 'Снять выделение с видимых';

  @override
  String get enable => 'Включить';

  @override
  String get disable => 'Отключить';

  @override
  String get bulkDelete => 'Удалить выбранные';

  @override
  String bulkDeleteConfirmation(int count) {
    return 'Будет удалено правил: $count. Это действие нельзя отменить. Продолжить?';
  }

  @override
  String get ruleDeleted => 'Правило удалено.';

  @override
  String rulesDeleted(int count) {
    return 'Удалено правил: $count.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return 'Статус обновлён для правил: $count.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'Не удалось загрузить правила: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'Не удалось обновить статус: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'Не удалось удалить правило: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'Не удалось выполнить массовое обновление: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'Не удалось выполнить массовое удаление: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'Не удалось загрузить историю вызовов: $error';
  }

  @override
  String get unknownDate => 'Неизвестная дата';

  @override
  String get deleteCallTitle => 'Удалить запись о вызове';

  @override
  String get deleteCallConfirmation =>
      'Вы хотите удалить эту запись о заблокированном вызове?';

  @override
  String get deleteAllHistoryTitle => 'Удалить всю историю';

  @override
  String get deleteAllHistoryConfirmation =>
      'Все записи о заблокированных вызовах будут удалены без возможности восстановления. Вы уверены?';

  @override
  String get callDeleted => 'Запись о вызове удалена.';

  @override
  String callDeleteError(Object error) {
    return 'Не удалось удалить запись: $error';
  }

  @override
  String get allHistoryDeleted => 'Вся история вызовов удалена.';

  @override
  String historyDeleteError(Object error) {
    return 'Не удалось очистить историю: $error';
  }

  @override
  String get deleteAllHistory => 'Удалить всю историю';

  @override
  String get retry => 'Повторить';

  @override
  String get noBlockedCalls => 'Заблокированных вызовов пока нет.';

  @override
  String get unknownNumber => 'Неизвестный номер';

  @override
  String matchedRule(Object description) {
    return 'Правило: $description';
  }

  @override
  String get deleteRecord => 'Удалить запись';

  @override
  String get patternEmpty => 'Шаблон номера не может быть пустым.';

  @override
  String get selectCountry => 'Пожалуйста, выберите страну.';

  @override
  String get invalidPattern => 'Разрешены только цифры и символ *.';

  @override
  String get patternTooShort => 'Шаблон должен содержать не менее 3 символов.';

  @override
  String get ruleUpdated => 'Правило успешно обновлено.';

  @override
  String get ruleSaved => 'Правило успешно сохранено.';

  @override
  String get operationFailed => 'Не удалось выполнить операцию.';

  @override
  String get unexpectedError => 'Непредвиденная ошибка';

  @override
  String get editBlockingRule => 'Изменить правило блокировки';

  @override
  String get newBlockingRule => 'Новое правило блокировки';

  @override
  String get editRuleDescription =>
      'Измените информацию существующего правила блокировки.';

  @override
  String get createRuleDescription =>
      'Создайте шаблон для телефонных номеров, которые хотите заблокировать.';

  @override
  String get wildcardDescription => 'Символ * обозначает любую цифру.';

  @override
  String get example => 'Пример';

  @override
  String get ruleDescription => 'Описание правила';

  @override
  String get ruleDescriptionHint => 'Например: Нежелательные звонки';

  @override
  String get saveRule => 'Сохранить правило';

  @override
  String get numbersLoadError => 'Не удалось загрузить номера';

  @override
  String get allowedNumberDeleted => 'Разрешённый номер удалён.';

  @override
  String get numberDeleteError => 'Не удалось удалить номер';

  @override
  String get deleteAllNumbers => 'Удалить все номера';

  @override
  String get deleteAllNumbersConfirmation =>
      'Все разрешённые номера будут удалены. Это действие нельзя отменить.';

  @override
  String get deleteAll => 'Удалить все';

  @override
  String get allAllowedNumbersDeleted => 'Все разрешённые номера удалены.';

  @override
  String get deleteNumber => 'Удалить номер';

  @override
  String deleteNumberConfirmation(String description) {
    return 'Удалить $description из списка разрешённых номеров?';
  }

  @override
  String get noAllowedNumbers => 'Разрешённых номеров пока нет.';

  @override
  String get addTrustedNumbersDescription =>
      'Вы можете добавить доверенные номера.';

  @override
  String get allowedNumber => 'Разрешённый номер';

  @override
  String get numberPatternEmpty => 'Шаблон номера не может быть пустым.';

  @override
  String get countrySelectionRequired => 'Пожалуйста, выберите страну.';

  @override
  String get invalidNumberPattern => 'Разрешены только цифры и символ *.';

  @override
  String get numberPatternTooShort =>
      'Шаблон должен содержать не менее 3 символов.';

  @override
  String get allowedNumberSaved => 'Разрешённый номер успешно сохранён.';

  @override
  String get saveFailed => 'Не удалось сохранить.';

  @override
  String get addAllowedNumberDescription =>
      'Введите номер телефона, который хотите исключить из правил блокировки вызовов.';

  @override
  String get wildcardUsage => 'Использование подстановочного символа';

  @override
  String get numberDescription => 'Описание номера';

  @override
  String get numberDescriptionHint => 'Например: Семья, Работа, Важный человек';

  @override
  String get saveNumber => 'Сохранить номер';

  @override
  String get backupOptions => 'Параметры резервного копирования';

  @override
  String get includeCallHistory => 'Включить историю вызовов';

  @override
  String get includeCallHistoryDescription =>
      'Записи о заблокированных вызовах также будут включены в резервную копию.';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get backupCompleted => 'Резервная копия успешно создана.';

  @override
  String get backupCancelled => 'Создание резервной копии отменено.';

  @override
  String get backupFailed => 'Не удалось создать резервную копию';

  @override
  String get restoreBackupConfirmation => 'Восстановить резервную копию?';

  @override
  String get restoreBackupWarning =>
      'Существующие правила блокировки и разрешённые номера будут заменены данными из резервной копии. Если резервная копия содержит историю вызовов, она также будет заменена. Это действие нельзя отменить. Продолжить?';

  @override
  String get backupRestored => 'Резервная копия успешно восстановлена.';

  @override
  String get restoreCancelled => 'Восстановление отменено.';

  @override
  String get restoreFailed => 'Не удалось восстановить резервную копию';

  @override
  String get createBackupDescription =>
      'Создайте резервную копию правил и номеров.';

  @override
  String get restoreBackupDescription =>
      'Восстановите ранее созданную резервную копию.';
}
