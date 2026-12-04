import 'package:supabase/supabase.dart';

class CheckInRepo {
  final SupabaseClient client;

  CheckInRepo({required this.client});

  Future<Map<String, dynamic>> checkIn(
    int shopId,
    double lat,
    double lng,
  ) async {
    final res = await client.rpc(
      'check_in',
      params: {'p_shop_id': shopId, 'p_latitude': lat, 'p_longitude': lng},
    );

    return res as Map<String, dynamic>;
  }
}
