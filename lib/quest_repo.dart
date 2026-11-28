import 'package:sippt/models/quest.dart';
import 'package:supabase/supabase.dart';

class QuestRepo {
  final SupabaseClient client;

  QuestRepo({required this.client});

  Future<List<Quest>> fetchActiveQuests() async {
    final response = await client
        .from('active_quests')
        .select('id, brand_id, value, expires_at, brands(name)');

    final List<Quest> quests = response.map((q) => Quest.fromJson(q)).toList();

    return quests;
  }
}
