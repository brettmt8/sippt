class Quest {
  final int id;
  final int brandId;
  final String brandName;
  final int value;
  final DateTime expiresAt;

  Quest({
    required this.id,
    required this.brandId,
    required this.brandName,
    required this.value,
    required this.expiresAt,
  });

  factory Quest.fromJson(Map<String, dynamic> json) {
    return Quest(
      id: json['id'] as int,
      brandId: json['brand_id'] as int,
      brandName: json['brands']['name'] as String,
      value: json['value'] as int,
      expiresAt: DateTime.parse(json['expires_at'] as String),
    );
  }

  @override
  String toString() {
    return 'Quest(id: $id, brand name: $brandName, value: $value, expires: $expiresAt)';
  }
}
