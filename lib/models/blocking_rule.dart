
class BlockingRule {
  final int id;
  final String countryCode;
  final String numberPattern;
  final String description;
  final bool isActive;
  final int createdAt;

  const BlockingRule({
    required this.id,
    required this.countryCode,
    required this.numberPattern,
    required this.description,
    required this.isActive,
    required this.createdAt,
  });

  factory BlockingRule.fromMap(Map<String, dynamic> map) {
    return BlockingRule(
      id: (map['id'] as num).toInt(),
      countryCode: map['countryCode'] as String,
      numberPattern: map['numberPattern'] as String,
      description: map['description'] as String,
      isActive: map['isActive'] as bool,
      createdAt: (map['createdAt'] as num).toInt(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'countryCode': countryCode,
      'numberPattern': numberPattern,
      'description': description,
      'isActive': isActive,
      'createdAt': createdAt,
    };
  }
}
