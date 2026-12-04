import 'package:sippt/models/check_in.dart';
import 'package:supabase/supabase.dart';

class CheckInRepo {
  final SupabaseClient client;

  CheckInRepo({required this.client});

  Future<CheckIn> checkIn(int shopId, double lat, double lng) async {
    final res = await client.rpc(
      'check_in',
      params: {'p_shop_id': shopId, 'p_latitude': lat, 'p_longitude': lng},
    );

    return CheckIn.fromJson(res as Map<String, dynamic>);
  }
}
