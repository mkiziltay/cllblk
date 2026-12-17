// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'CallBlocker';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get rules => 'Engelleme Kuralları';

  @override
  String get history => 'Engellenen Aramalar';

  @override
  String get settings => 'Ayarlar';

  @override
  String get allowedNumbers => 'İzin Verilen Numaralar';

  @override
  String get quickActions => 'Hızlı İşlemler';

  @override
  String get addRule => 'Yeni engelleme kuralı ekle';

  @override
  String get addRuleSubtitle => 'Yeni numara şablonu oluştur';

  @override
  String get addAllowedNumber => 'Numara Ekle';

  @override
  String get blockingRules => 'Engelleme kuralları';

  @override
  String get blockedCalls => 'Engellenen aramalar';

  @override
  String get allowedNumbersCount => 'İzin verilen numaralar';

  @override
  String get refresh => 'Yenile';

  @override
  String get save => 'Kaydet';

  @override
  String get delete => 'Sil';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get edit => 'Düzenle';

  @override
  String get search => 'Ara';

  @override
  String get all => 'Tümü';

  @override
  String get active => 'Aktif';

  @override
  String get inactive => 'Pasif';

  @override
  String get description => 'Açıklama';

  @override
  String get countryRegion => 'Ülke / Bölge';

  @override
  String get numberPattern => 'Numara şablonu';

  @override
  String get saveChanges => 'Değişiklikleri Kaydet';

  @override
  String get saving => 'Kaydediliyor...';

  @override
  String get dataManagement => 'VERİ YÖNETİMİ';

  @override
  String get application => 'UYGULAMA';

  @override
  String get createBackup => 'Yedek oluştur';

  @override
  String get restoreBackup => 'Yedeği geri yükle';

  @override
  String get about => 'Uygulama hakkında';

  @override
  String get navigationHome => 'Ana Sayfa';

  @override
  String get navigationRules => 'Kurallar';

  @override
  String get navigationHistory => 'Geçmiş';

  @override
  String get navigationSettings => 'Ayarlar';

  @override
  String get permissionChecking => 'İzin durumları kontrol ediliyor...';

  @override
  String get contactsPermissionRequired => 'Kişiler izni gerekli';

  @override
  String get contactsPermissionDescription =>
      'Çift SIM kartlı telefonlarda arama filtreleme hizmetinin çalışması için Kişiler iznini etkinleştirmeniz gerekiyor.';

  @override
  String get grantContactsPermission => 'Kişiler İznini Etkinleştir';

  @override
  String get phonePermissionRequired => 'Telefon durumu izni gerekli';

  @override
  String get phonePermissionDescription =>
      'Çift SIM kartlı telefonlarda SIM abonelik bilgilerini kontrol edebilmek için telefon durumu iznini etkinleştirmelisiniz.';

  @override
  String get grantPhonePermission => 'Telefon Durumu İznini Ver';

  @override
  String get processing => 'İşlem yapılıyor...';

  @override
  String get blockingEnabled => 'Arama engelleme etkin';

  @override
  String get blockingEnabledDescription =>
      'Kişiler izni ve Android arama filtreleme rolü etkin.';

  @override
  String get blockingNotEnabled => 'Engelleme henüz etkin değil';

  @override
  String get blockingNotEnabledDescription =>
      'Kişiler izni mevcut. Arama engelleme özelliğini kullanabilmek için Android arama filtreleme rolünü etkinleştirin.';

  @override
  String get enableBlocking => 'Engellemeyi Etkinleştir';

  @override
  String get addAllowedNumberSubtitle =>
      'Güvenilir numaralarınızı yönetin ve engellemeden muaf tutun.';

  @override
  String get contactsExplanationTitle => 'Kişiler izni gerekli';

  @override
  String get contactsExplanation =>
      'CallBlocker uygulamasının çift SIM kartlı telefonlarda arama filtreleme hizmetinin doğru çalışabilmesi için Kişiler iznine ihtiyacı vardır.';

  @override
  String get continueButton => 'Devam et';

  @override
  String get notNow => 'Daha Sonra';

  @override
  String get roleExplanationTitle => 'Arama engellemeyi etkinleştir';

  @override
  String get roleExplanation =>
      'CallBlocker uygulamasının gelen aramaları oluşturduğunuz engelleme kurallarına göre kontrol edebilmesi için Android arama filtreleme rolüne ihtiyacı vardır.';

  @override
  String get contactsPermissionGranted => 'Kişiler izni başarıyla verildi.';

  @override
  String get contactsPermissionDenied => 'Kişiler izni verilmedi.';

  @override
  String get phonePermissionGranted => 'Telefon durumu izni başarıyla verildi.';

  @override
  String get phonePermissionDenied => 'Telefon durumu izni verilmedi.';

  @override
  String get roleGranted => 'Arama filtreleme rolü etkinleştirildi.';

  @override
  String get roleDenied => 'Arama filtreleme rolü etkinleştirilmedi.';

  @override
  String get dataLoadError => 'Veriler yüklenemedi';

  @override
  String get permissionCheckError => 'İzin durumu kontrol edilemedi';

  @override
  String get roleCheckError => 'Arama filtreleme rolü kontrol edilemedi';

  @override
  String get permissionRequestError => 'İzin isteği başarısız';

  @override
  String get contactsPermissionError => 'Kişiler izni alınamadı';

  @override
  String get phonePermissionError => 'Telefon izni alınamadı';

  @override
  String get rulesSearchHint => 'Kural, numara veya açıklama ara...';

  @override
  String get noRulesYet => 'Henüz engelleme kuralı eklenmemiş.';

  @override
  String get noMatchingRules => 'Aramanızla eşleşen kural bulunamadı.';

  @override
  String get noDescription => 'Açıklama yok';

  @override
  String selectedRules(int count) {
    return '$count kural seçildi';
  }

  @override
  String get clearSelection => 'Seçimi temizle';

  @override
  String get selectVisible => 'Görünenleri seç';

  @override
  String get deselectVisible => 'Görünenleri bırak';

  @override
  String get enable => 'Etkinleştir';

  @override
  String get disable => 'Devre dışı';

  @override
  String get bulkDelete => 'Toplu silme';

  @override
  String bulkDeleteConfirmation(int count) {
    return '$count adet kural silinecek. Bu işlem geri alınamaz. Devam etmek istiyor musunuz?';
  }

  @override
  String get ruleDeleted => 'Kural silindi.';

  @override
  String rulesDeleted(int count) {
    return '$count kural silindi.';
  }

  @override
  String ruleStatusUpdated(int count) {
    return '$count kuralın durumu güncellendi.';
  }

  @override
  String rulesLoadError(Object error) {
    return 'Kurallar yüklenemedi: $error';
  }

  @override
  String ruleUpdateError(Object error) {
    return 'Durum güncellenemedi: $error';
  }

  @override
  String ruleDeleteError(Object error) {
    return 'Silme başarısız: $error';
  }

  @override
  String bulkUpdateError(Object error) {
    return 'Toplu güncelleme başarısız: $error';
  }

  @override
  String bulkDeleteError(Object error) {
    return 'Toplu silme başarısız: $error';
  }

  @override
  String historyLoadError(Object error) {
    return 'Arama geçmişi yüklenemedi: $error';
  }

  @override
  String get unknownDate => 'Tarih bilinmiyor';

  @override
  String get deleteCallTitle => 'Arama kaydını sil';

  @override
  String get deleteCallConfirmation =>
      'Bu engellenen arama kaydını silmek istiyor musunuz?';

  @override
  String get deleteAllHistoryTitle => 'Bütün geçmişi sil';

  @override
  String get deleteAllHistoryConfirmation =>
      'Engellenen bütün arama kayıtları kalıcı olarak silinecek. Emin misiniz?';

  @override
  String get callDeleted => 'Arama kaydı silindi.';

  @override
  String callDeleteError(Object error) {
    return 'Kayıt silinemedi: $error';
  }

  @override
  String get allHistoryDeleted => 'Bütün arama geçmişi temizlendi.';

  @override
  String historyDeleteError(Object error) {
    return 'Geçmiş temizlenemedi: $error';
  }

  @override
  String get deleteAllHistory => 'Bütün geçmişi sil';

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get noBlockedCalls => 'Henüz engellenen arama bulunmuyor.';

  @override
  String get unknownNumber => 'Bilinmeyen numara';

  @override
  String matchedRule(Object description) {
    return 'Kural: $description';
  }

  @override
  String get deleteRecord => 'Kaydı sil';

  @override
  String get patternEmpty => 'Numara şablonu boş olamaz.';

  @override
  String get selectCountry => 'Lütfen ülke seçin.';

  @override
  String get invalidPattern => 'Yalnızca rakam ve * kullanabilirsiniz.';

  @override
  String get patternTooShort => 'Şablon en az 3 karakter olmalıdır.';

  @override
  String get ruleUpdated => 'Kural başarıyla güncellendi.';

  @override
  String get ruleSaved => 'Kural başarıyla kaydedildi.';

  @override
  String get operationFailed => 'İşlem gerçekleştirilemedi.';

  @override
  String get unexpectedError => 'Beklenmeyen hata';

  @override
  String get editBlockingRule => 'Engelleme Kuralını Düzenle';

  @override
  String get newBlockingRule => 'Yeni Engelleme Kuralı';

  @override
  String get editRuleDescription =>
      'Mevcut engelleme kuralının bilgilerini düzenleyin.';

  @override
  String get createRuleDescription =>
      'Engellemek istediğiniz telefon numarası için bir şablon oluşturun.';

  @override
  String get wildcardDescription =>
      '* işareti herhangi bir rakamı temsil eder.';

  @override
  String get example => 'Örnek';

  @override
  String get ruleDescription => 'Kural açıklaması';

  @override
  String get ruleDescriptionHint => 'Örneğin: İstenmeyen çağrılar';

  @override
  String get saveRule => 'Kuralı Kaydet';

  @override
  String get numbersLoadError => 'Numaralar yüklenemedi';

  @override
  String get allowedNumberDeleted => 'İzin verilen numara silindi.';

  @override
  String get numberDeleteError => 'Numara silinemedi';

  @override
  String get deleteAllNumbers => 'Tüm numaraları sil';

  @override
  String get deleteAllNumbersConfirmation =>
      'İzin verilen bütün numaralar silinecek. Bu işlem geri alınamaz.';

  @override
  String get deleteAll => 'Tümünü Sil';

  @override
  String get allAllowedNumbersDeleted =>
      'Bütün izin verilen numaralar silindi.';

  @override
  String get deleteNumber => 'Numarayı sil';

  @override
  String deleteNumberConfirmation(String description) {
    return '$description izin verilenler listesinden silinsin mi?';
  }

  @override
  String get noAllowedNumbers => 'Henüz izin verilen numara yok.';

  @override
  String get addTrustedNumbersDescription =>
      'Güvenilir numaralarınızı ekleyebilirsiniz.';

  @override
  String get allowedNumber => 'İzin verilen numara';

  @override
  String get numberPatternEmpty => 'Numara şablonu boş olamaz.';

  @override
  String get countrySelectionRequired => 'Lütfen ülke seçimini yapın.';

  @override
  String get invalidNumberPattern => 'Yalnızca rakam ve * kullanabilirsiniz.';

  @override
  String get numberPatternTooShort => 'Şablon en az 3 karakter olmalıdır.';

  @override
  String get allowedNumberSaved => 'İzin verilen numara başarıyla kaydedildi.';

  @override
  String get saveFailed => 'Kayıt gerçekleştirilemedi.';

  @override
  String get addAllowedNumberDescription =>
      'Arama engelleme kurallarından muaf tutmak istediğiniz telefon numarasını tanımlayın.';

  @override
  String get wildcardUsage => 'Joker karakter kullanımı';

  @override
  String get numberDescription => 'Numara açıklaması';

  @override
  String get numberDescriptionHint => 'Örneğin: Aile, İş, Önemli kişi';

  @override
  String get saveNumber => 'Numarayı Kaydet';

  @override
  String get backupOptions => 'Yedekleme seçenekleri';

  @override
  String get includeCallHistory => 'Arama geçmişini dahil et';

  @override
  String get includeCallHistoryDescription =>
      'Engellenen arama kayıtları da yedeklenir.';

  @override
  String get continueLabel => 'Devam et';

  @override
  String get backupCompleted => 'Yedekleme başarıyla tamamlandı.';

  @override
  String get backupCancelled => 'Yedekleme iptal edildi.';

  @override
  String get backupFailed => 'Yedekleme başarısız';

  @override
  String get restoreBackupConfirmation => 'Yedeği geri yükle?';

  @override
  String get restoreBackupWarning =>
      'Mevcut engelleme kuralları ve izin verilen numaralar yedekteki verilerle değiştirilecek. Yedekte arama geçmişi varsa o da değiştirilecek. Bu işlem geri alınamaz. Devam etmek istiyor musunuz?';

  @override
  String get backupRestored => 'Yedek başarıyla geri yüklendi.';

  @override
  String get restoreCancelled => 'Geri yükleme iptal edildi.';

  @override
  String get restoreFailed => 'Geri yükleme başarısız';

  @override
  String get createBackupDescription =>
      'Kurallarınızı ve numaralarınızı yedekleyin.';

  @override
  String get restoreBackupDescription =>
      'Daha önce oluşturduğunuz yedeği yükleyin.';
}
