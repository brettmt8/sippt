import 'package:sippt/models/check_in.dart';
import 'package:supabase/supabase.dart';

class CheckInRepo {
  final SupabaseClient client;

  CheckInRepo({required this.client});

  String get _userId =>
      client.auth.currentUser?.id ?? (throw StateError('Not signed in'));

  Future<CheckIn> checkIn(int shopId, double lat, double lng) async {
    final res = await client.rpc(
      'check_in',
      params: {'p_shop_id': shopId, 'p_latitude': lat, 'p_longitude': lng},
    );

    return CheckIn.fromJson(res as Map<String, dynamic>);
  }

  Future<List<CheckIn>> getHistory() async {
    final res = await client
        .from('check_ins')
        .select('id, shop_id, pts_awarded, created_at')
        .eq('user_id', _userId)
        .order('created_at', ascending: false);
    return res.map((c) => CheckIn.fromJson(c)).toList();
  }
}
