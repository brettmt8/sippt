class CheckIn {
  final int id;
  final int shopId;
  final int ptsAwarded;
  final DateTime createdAt;

  const CheckIn({
    required this.id,
    required this.shopId,
    required this.ptsAwarded,
    required this.createdAt,
  });

  factory CheckIn.fromJson(Map<String, dynamic> json) {
    return CheckIn(
      id: json['id'] as int,
      shopId: json['shop_id'] as int,
      ptsAwarded: json['pts_awarded'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  @override
  String toString() {
    return "CheckIn(id: $id, shopId: $shopId, ptsAwarded: $ptsAwarded, createdAt: $createdAt)";
  }
}
