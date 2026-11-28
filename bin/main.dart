import 'package:dotenv/dotenv.dart';
import 'package:sippt/quest_repo.dart';
import 'package:supabase/supabase.dart';

Future<void> main() async {
  final env = DotEnv()..load();
  final client = SupabaseClient(
    env['SUPABASE_URL']!,
    env['SUPABASE_PUBLISHABLE_KEY']!,
  );

  try {
    final questRepo = QuestRepo(client: client);
    final quests = await questRepo.fetchActiveQuests();
    print(quests);
  } finally {
    await client.dispose();
  }
}
