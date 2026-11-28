import 'package:sippt/models/quest.dart';
import 'package:supabase/supabase.dart';

class QuestRepo {
  final SupabaseClient client;

  QuestRepo({required this.client});

  Future<List<Quest>> fetchActiveQuests() async {
    final List<Quest> quests = [];
    final now = DateTime.now().toUtc().toIso8601String();
    final response = await client
        .from('quests')
        .select('id, brand_id, value, expires_at, brands(name)')
        .gt('expires_at', now);

    for (final qMap in response) {
      final quest = Quest.fromJson(qMap);
      quests.add(quest);
    }

    return quests;
  }
}
