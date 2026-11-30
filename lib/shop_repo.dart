import 'package:sippt/models/shop.dart';
import 'package:supabase/supabase.dart';

class ShopRepo {
  final SupabaseClient client;

  ShopRepo({required this.client});

  Future<List<Shop>> fetchShopsByBrandId(int brandId) async {
    final response = await client
        .from('shops')
        .select('id, brand_id, address, latitude, longitude, brands(id, name)')
        .eq('brand_id', brandId);

    return response.map((s) => Shop.fromJson(s)).toList();
  }
}
