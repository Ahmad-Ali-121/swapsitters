import 'package:family_app/core/config/env.dart';
import 'package:family_app/core/design_system/design_system.dart';
import 'package:family_app/features/auth/ui/views/auth_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
  );

  runApp(const ProviderScope(child: SwapsittersApp()));
}

class SwapsittersApp extends StatelessWidget {
  const SwapsittersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Swapsitters',
      theme: SsTheme.light(),
      darkTheme: SsTheme.dark(),
      // Follows the phone's light or dark setting.
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
    );
  }
}
