import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/vybe_app.dart';
import 'core/supabase/vybe_supabase.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await VybeSupabase.initialize();
  runApp(const ProviderScope(child: VybeApp()));
}
