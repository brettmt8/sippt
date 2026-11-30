class Shop {
  final int id;
  final int brandId;
  final String brandName;
  final String address;
  final double lat;
  final double lng;

  Shop({
    required this.id,
    required this.brandId,
    required this.brandName,
    required this.address,
    required this.lat,
    required this.lng,
  });

  factory Shop.fromJson(Map<String, dynamic> json) {
    return Shop(
      id: json['id'] as int,
      brandId: json['brand_id'] as int,
      brandName: json['brands']['name'] as String,
      address: json['address'] as String,
      lat: (json['latitude'] as num).toDouble(),
      lng: (json['longitude'] as num).toDouble(),
    );
  }

  @override
  String toString() {
    return "Shop(id: $id, brand name: $brandName, address: $address, coords: [$lat, $lng])";
  }
}
