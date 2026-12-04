import 'dart:io';

import 'package:dotenv/dotenv.dart';
import 'package:sippt/check_in_repo.dart';
import 'package:supabase/supabase.dart';

/// scratch script for testing check-ins end to end
Future<void> main() async {
  final env = DotEnv()..load();
  final client = SupabaseClient(
    env['SUPABASE_URL']!,
    env['SUPABASE_PUBLISHABLE_KEY']!,
  );

  try {
    final auth = await client.auth.signInWithPassword(
      email: env['TEST_EMAIL']!,
      password: env['TEST_PW']!,
    );
    print('Signed in as ${auth.user?.id}');

    final CheckInRepo ciRepo = CheckInRepo(client: client);
    final res = await ciRepo.checkIn(2, 42.34696696054614, -71.08218401668911);
    print(res);
  } on AuthException catch (e) {
    stderr.writeln('Auth failed: ${e.message}');
  } on PostgrestException catch (e) {
    // errors raised in my rpc function like "too far from shop" land here.
    stderr.writeln('Check-in rejected: ${e.message}');
  } finally {
    await client.auth.signOut();
    await client.dispose();
  }
}
