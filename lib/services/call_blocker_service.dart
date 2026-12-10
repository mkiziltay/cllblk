import 'package:flutter/services.dart';

class CallBlockerService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.callblocker/database',
  );

  // Yeni kural ekle
  static Future<int> addRule({
    required String countryCode,
    required String numberPattern,
    String description = '',
    bool isActive = true,
  }) async {
    final result = await _channel.invokeMethod<int>('addRule', {
      'countryCode': countryCode,
      'numberPattern': numberPattern,
      'description': description,
      'isActive': isActive,
    });

    if (result == null) {
      throw Exception('Kayıt ID değeri alınamadı.');
    }

    return result;
  }

  // Bütün kuralları getir
  static Future<List<Map<String, dynamic>>> getRules() async {
    final result = await _channel.invokeMethod<List<dynamic>>('getRules');

    if (result == null) {
      return [];
    }

    return result
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  // Kural güncelle
  static Future<void> updateRule({
    required int id,
    required String countryCode,
    required String numberPattern,
    required String description,
    required bool isActive,
    required int createdAt,
  }) async {
    await _channel.invokeMethod('updateRule', {
      'id': id,
      'countryCode': countryCode,
      'numberPattern': numberPattern,
      'description': description,
      'isActive': isActive,
      'createdAt': createdAt,
    });
  }

  // Kural sil
  static Future<void> deleteRule(int id) async {
    await _channel.invokeMethod('deleteRule', {'id': id});
  }

  // Kuralı etkinleştir / devre dışı bırak
  static Future<void> setRuleActive(int id, bool isActive) async {
    await _channel.invokeMethod('setRuleActive', {
      'id': id,
      'isActive': isActive,
    });
  }

  // Birden fazla kuralı etkinleştir veya devre dışı bırak
  static Future<int> setRulesActive(List<int> ruleIds, bool isActive) async {
    if (ruleIds.isEmpty) return 0;

    final result = await _channel.invokeMethod<int>('setRulesActive', {
      'ruleIds': ruleIds,
      'isActive': isActive,
    });

    return result ?? 0;
  }

  // Birden fazla kuralı sil
  static Future<int> deleteRules(List<int> ruleIds) async {
    if (ruleIds.isEmpty) return 0;

    final result = await _channel.invokeMethod<int>('deleteRules', {
      'ruleIds': ruleIds,
    });

    return result ?? 0;
  }

  
  // Engellenen bütün aramaları getir
  static Future<List<Map<String, dynamic>>> getBlockedCalls() async {
    final result = await _channel.invokeMethod<List<dynamic>>(
      'getBlockedCalls',
    );

    if (result == null) {
      return [];
    }

    return result
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  
  // İzin verilen numara ekle
  static Future<int> addAllowedNumber({
    required String countryCode,
    required String numberPattern,
    String description = '',
  }) async {
    final result = await _channel.invokeMethod<int>(
      'addAllowedNumber',
      {
        'countryCode': countryCode,
        'numberPattern': numberPattern,
        'description': description,
      },
    );

    if (result == null) {
      throw Exception('Kayıt ID değeri alınamadı.');
    }

    return result;
  }

  // İzin verilen numaraları getir
  static Future<List<Map<String, dynamic>>> getAllowedNumbers() async {
    final result = await _channel.invokeMethod<List<dynamic>>(
      'getAllowedNumbers',
    );

    if (result == null) {
      return [];
    }

    return result
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  // İzin verilen tek numarayı sil
  static Future<void> deleteAllowedNumber(int id) async {
    await _channel.invokeMethod('deleteAllowedNumber', {
      'id': id,
    });
  }

  // Bütün izin verilen numaraları sil
  static Future<void> deleteAllAllowedNumbers() async {
    await _channel.invokeMethod('deleteAllAllowedNumbers');
  }


  // Tek bir engellenen arama kaydını sil
  static Future<void> deleteBlockedCall(int id) async {
    await _channel.invokeMethod('deleteBlockedCall', {
      'id': id,
    });
  }

  // Bütün engellenen arama geçmişini sil
  static Future<void> deleteAllBlockedCalls() async {
    await _channel.invokeMethod('deleteAllBlockedCalls');
  }


  // Android arama filtreleme rolü verilmiş mi?
  static Future<bool> isCallScreeningRoleHeld() async {
    final result = await _channel.invokeMethod<bool>(
      'isCallScreeningRoleHeld',
    );

    return result ?? false;
  }

  // Android resmi arama filtreleme rol ekranını aç
  static Future<bool> requestCallScreeningRole() async {
    final result = await _channel.invokeMethod<bool>(
      'requestCallScreeningRole',
    );

    return result ?? false;
  }

  static Future<bool> hasContactsPermission() async {
  final result = await _channel.invokeMethod<bool>(
    'hasContactsPermission',
  );

  return result ?? false;
}

static Future<void> requestContactsPermission() async {
  await _channel.invokeMethod('requestContactsPermission');
}

static Future<bool> hasPhoneStatePermission() async {
  final result = await _channel.invokeMethod<bool>(
    'hasPhoneStatePermission',
  );

  return result ?? false;
}

static Future<void> requestPhoneStatePermission() async {
  await _channel.invokeMethod('requestPhoneStatePermission');
}


}
