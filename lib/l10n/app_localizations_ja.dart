// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'ホーム';

  @override
  String get rules => 'ブロックルール';

  @override
  String get history => 'ブロックした通話';

  @override
  String get settings => '設定';

  @override
  String get allowedNumbers => '許可する番号';

  @override
  String get quickActions => 'クイック操作';

  @override
  String get addRule => '新しいブロックルールを追加';

  @override
  String get addRuleSubtitle => '新しい電話番号パターンを作成';

  @override
  String get addAllowedNumber => '番号を追加';

  @override
  String get blockingRules => 'ブロックルール';

  @override
  String get blockedCalls => 'ブロックした通話';

  @override
  String get allowedNumbersCount => '許可する番号';

  @override
  String get refresh => '更新';

  @override
  String get save => '保存';

  @override
  String get delete => '削除';

  @override
  String get cancel => 'キャンセル';

  @override
  String get edit => '編集';

  @override
  String get search => '検索';

  @override
  String get all => 'すべて';

  @override
  String get active => '有効';

  @override
  String get inactive => '無効';

  @override
  String get description => '説明';

  @override
  String get countryRegion => '国 / 地域';

  @override
  String get numberPattern => '電話番号パターン';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get saving => '保存中...';

  @override
  String get dataManagement => 'データ管理';

  @override
  String get application => 'アプリケーション';

  @override
  String get createBackup => 'バックアップを作成';

  @override
  String get restoreBackup => 'バックアップを復元';

  @override
  String get about => 'アプリについて';

  @override
  String get navigationHome => 'ホーム';

  @override
  String get navigationRules => 'ルール';

  @override
  String get navigationHistory => '履歴';

  @override
  String get navigationSettings => '設定';

  @override
  String get permissionChecking => '権限を確認中...';

  @override
  String get contactsPermissionRequired => '連絡先へのアクセス権限が必要です';

  @override
  String get contactsPermissionDescription =>
      'デュアルSIM端末で通話フィルタリングを正しく動作させるには、連絡先へのアクセス権限が必要です。';

  @override
  String get grantContactsPermission => '連絡先へのアクセスを許可';

  @override
  String get phonePermissionRequired => '電話の状態へのアクセス権限が必要です';

  @override
  String get phonePermissionDescription =>
      'デュアルSIM端末でSIMの契約情報を確認するには、電話の状態へのアクセス権限が必要です。';

  @override
  String get grantPhonePermission => '電話の状態へのアクセスを許可';

  @override
  String get processing => '処理中...';

  @override
  String get blockingEnabled => '着信ブロックが有効です';

  @override
  String get blockingEnabledDescription =>
      '連絡先へのアクセス権限とAndroidの通話スクリーニングの役割が有効になっています。';

  @override
  String get blockingNotEnabled => '着信ブロックはまだ有効になっていません';

  @override
  String get blockingNotEnabledDescription =>
      '連絡先へのアクセス権限は許可されています。着信ブロックを使用するには、Androidの通話スクリーニングの役割を有効にしてください。';

  @override
  String get enableBlocking => '着信ブロックを有効にする';

  @override
  String get addAllowedNumberSubtitle => '信頼できる番号を管理し、ブロック対象から除外します。';

  @override
  String get contactsExplanationTitle => '連絡先へのアクセス権限が必要です';

  @override
  String get contactsExplanation =>
      'CallBlockerがデュアルSIM端末でAndroidの通話スクリーニング機能と正しく連携するには、連絡先へのアクセス権限が必要です。';

  @override
  String get continueButton => '続行';

  @override
  String get notNow => '後で';

  @override
  String get roleExplanationTitle => '着信ブロックを有効にする';

  @override
  String get roleExplanation =>
      'CallBlockerが着信をブロックルールに照らして確認するには、Androidの通話スクリーニングの役割が必要です。';

  @override
  String get contactsPermissionGranted => '連絡先へのアクセス権限が正常に有効になりました。';

  @override
  String get contactsPermissionDenied => '連絡先へのアクセス権限は有効になりませんでした。';

  @override
  String get phonePermissionGranted => '電話の状態へのアクセス権限が正常に有効になりました。';

  @override
  String get phonePermissionDenied => '電話の状態へのアクセス権限は有効になりませんでした。';

  @override
  String get roleGranted => '通話スクリーニングの役割が正常に有効になりました。';

  @override
  String get roleDenied => '通話スクリーニングの役割は有効になりませんでした。';

  @override
  String get dataLoadError => 'データの読み込みに失敗しました';

  @override
  String get permissionCheckError => '権限の確認に失敗しました';

  @override
  String get roleCheckError => '通話スクリーニングの役割の確認に失敗しました';

  @override
  String get permissionRequestError => '権限のリクエストに失敗しました';

  @override
  String get contactsPermissionError => '連絡先へのアクセス権限を取得できませんでした';

  @override
  String get phonePermissionError => '電話の状態へのアクセス権限を取得できませんでした';

  @override
  String get rulesSearchHint => 'ルール、番号、説明を検索...';

  @override
  String get noRulesYet => 'ブロックルールはまだ追加されていません。';

  @override
  String get noMatchingRules => '検索条件に一致するルールは見つかりませんでした。';

  @override
  String get noDescription => '説明なし';

  @override
  String selectedRules(int count) {
    return '$count件のルールを選択中';
  }

  @override
  String get clearSelection => '選択を解除';

  @override
  String get selectVisible => '表示中の項目を選択';

  @override
  String get deselectVisible => '表示中の項目の選択を解除';

  @override
  String get enable => '有効にする';

  @override
  String get disable => '無効にする';

  @override
  String get bulkDelete => '一括削除';

  @override
  String bulkDeleteConfirmation(int count) {
    return '$count件のルールが削除されます。この操作は取り消せません。続行しますか？';
  }

  @override
  String get ruleDeleted => 'ルールを削除しました。';

  @override
  String rulesDeleted(int count) {
    return '$count件のルールを削除しました。';
  }

  @override
  String ruleStatusUpdated(int count) {
    return '$count件のルールの状態を更新しました。';
  }

  @override
  String rulesLoadError(Object error) {
    return 'ルールの読み込みに失敗しました: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return '状態の更新に失敗しました: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'ルールの削除に失敗しました: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return '一括更新に失敗しました: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return '一括削除に失敗しました: $error';
  }

  @override
  String historyLoadError(Object error) {
    return '通話履歴の読み込みに失敗しました: $error';
  }

  @override
  String get unknownDate => '不明な日付';

  @override
  String get deleteCallTitle => '通話履歴を削除';

  @override
  String get deleteCallConfirmation => 'このブロックした通話の履歴を削除しますか？';

  @override
  String get deleteAllHistoryTitle => 'すべての履歴を削除';

  @override
  String get deleteAllHistoryConfirmation =>
      'ブロックした通話の履歴がすべて完全に削除されます。よろしいですか？';

  @override
  String get callDeleted => '通話履歴を削除しました。';

  @override
  String callDeleteError(Object error) {
    return '履歴の削除に失敗しました: $error';
  }

  @override
  String get allHistoryDeleted => 'すべての通話履歴を削除しました。';

  @override
  String historyDeleteError(Object error) {
    return '履歴の消去に失敗しました: $error';
  }

  @override
  String get deleteAllHistory => 'すべての履歴を削除';

  @override
  String get retry => '再試行';

  @override
  String get noBlockedCalls => 'ブロックした通話はまだありません。';

  @override
  String get unknownNumber => '不明な番号';

  @override
  String matchedRule(Object description) {
    return 'ルール: $description';
  }

  @override
  String get deleteRecord => '履歴を削除';

  @override
  String get patternEmpty => '電話番号パターンを空にすることはできません。';

  @override
  String get selectCountry => '国を選択してください。';

  @override
  String get invalidPattern => '数字と*のみ使用できます。';

  @override
  String get patternTooShort => 'パターンは3文字以上で入力してください。';

  @override
  String get ruleUpdated => 'ルールを正常に更新しました。';

  @override
  String get ruleSaved => 'ルールを正常に保存しました。';

  @override
  String get operationFailed => '操作を完了できませんでした。';

  @override
  String get unexpectedError => '予期しないエラー';

  @override
  String get editBlockingRule => 'ブロックルールを編集';

  @override
  String get newBlockingRule => '新しいブロックルール';

  @override
  String get editRuleDescription => '既存のブロックルールの情報を編集します。';

  @override
  String get createRuleDescription => 'ブロックしたい電話番号のパターンを作成します。';

  @override
  String get wildcardDescription => '記号は任意の数字を表します。';

  @override
  String get example => '例';

  @override
  String get ruleDescription => 'ルールの説明';

  @override
  String get ruleDescriptionHint => '例: 迷惑電話';

  @override
  String get saveRule => 'ルールを保存';

  @override
  String get numbersLoadError => '番号の読み込みに失敗しました';

  @override
  String get allowedNumberDeleted => '許可された番号を削除しました。';

  @override
  String get numberDeleteError => '番号の削除に失敗しました';

  @override
  String get deleteAllNumbers => 'すべての番号を削除';

  @override
  String get deleteAllNumbersConfirmation => '許可された番号がすべて削除されます。この操作は取り消せません。';

  @override
  String get deleteAll => 'すべて削除';

  @override
  String get allAllowedNumbersDeleted => '許可された番号をすべて削除しました。';

  @override
  String get deleteNumber => '番号を削除';

  @override
  String deleteNumberConfirmation(String description) {
    return '許可する番号のリストから$descriptionを削除しますか？';
  }

  @override
  String get noAllowedNumbers => '許可された番号はまだありません。';

  @override
  String get addTrustedNumbersDescription => '信頼できる番号を追加できます。';

  @override
  String get allowedNumber => '許可する番号';

  @override
  String get numberPatternEmpty => '電話番号パターンを空にすることはできません。';

  @override
  String get countrySelectionRequired => '国を選択してください。';

  @override
  String get invalidNumberPattern => '数字とのみ使用できます。';

  @override
  String get numberPatternTooShort => 'パターンは3文字以上で入力してください。';

  @override
  String get allowedNumberSaved => '許可する番号を正常に保存しました。';

  @override
  String get saveFailed => '保存に失敗しました。';

  @override
  String get addAllowedNumberDescription => '着信ブロックルールの対象から除外する電話番号を入力してください。';

  @override
  String get wildcardUsage => 'ワイルドカードの使用方法';

  @override
  String get numberDescription => '番号の説明';

  @override
  String get numberDescriptionHint => '例: 家族、仕事、大切な人';

  @override
  String get saveNumber => '番号を保存';

  @override
  String get backupOptions => 'バックアップオプション';

  @override
  String get includeCallHistory => '通話履歴を含める';

  @override
  String get includeCallHistoryDescription => 'ブロックした通話の履歴もバックアップに含まれます。';

  @override
  String get continueLabel => '続行';

  @override
  String get backupCompleted => 'バックアップが正常に完了しました。';

  @override
  String get backupCancelled => 'バックアップをキャンセルしました。';

  @override
  String get backupFailed => 'バックアップに失敗しました';

  @override
  String get restoreBackupConfirmation => 'バックアップを復元しますか？';

  @override
  String get restoreBackupWarning =>
      '既存のブロックルールと許可された番号は、バックアップ内のデータに置き換えられます。バックアップに通話履歴が含まれている場合、その履歴も置き換えられます。この操作は取り消せません。続行しますか？';

  @override
  String get backupRestored => 'バックアップを正常に復元しました。';

  @override
  String get restoreCancelled => '復元をキャンセルしました。';

  @override
  String get restoreFailed => 'バックアップの復元に失敗しました';

  @override
  String get createBackupDescription => 'ルールと番号のバックアップを作成します。';

  @override
  String get restoreBackupDescription => '以前に作成したバックアップを復元します。';
}
