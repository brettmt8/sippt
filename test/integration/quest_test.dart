import 'package:dotenv/dotenv.dart';
import 'package:sippt/quest_repo.dart';
import 'package:supabase/supabase.dart';
import 'package:test/test.dart';

Future<void> main() async {
  late SupabaseClient client;
  late QuestRepo questRepo;

  setUpAll(() {
    final env = DotEnv()..load();
    client = SupabaseClient(
      env['SUPABASE_URL']!,
      env['SUPABASE_PUBLISHABLE_KEY']!,
    );

    questRepo = QuestRepo(client: client);
  });

  tearDown(() async {
    await client.dispose();
  });

  test('only one active quest per brand', () async {
    final activeQuests = await questRepo.fetchActiveQuests();
    final seen = <int>{};
    final duplicates = activeQuests.where((q) => !seen.add(q.brandId)).toList();
    expect(
      duplicates,
      isEmpty,
      reason: 'expected one active quest per brand: $duplicates',
    );
  });
}
