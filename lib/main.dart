import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/config/app_config.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  usePathUrlStrategy();
  WidgetsFlutterBinding.ensureInitialized();

  // Fail fast if --dart-define values were not provided at build time.
  // This surfaces misconfigured builds immediately with a clear error message
  // rather than crashing silently when the first Supabase call is made.
  AppConfig.validate();

  await Supabase.initialize(
    url: AppConfig.supabaseUrl,
    // The "anon" key is published as "publishableKey" in supabase_flutter 2.x.
    // The value is still the public key passed via SUPABASE_ANON_KEY.
    publishableKey: AppConfig.supabaseAnonKey,
  );

  runApp(
    ProviderScope(
      // Riverpod 3 retries failed providers by default, which would delay error
      // messages, e.g. when a student opens a wrong share code.
      retry: (_, _) => null,
      child: const EDictationApp(),
    ),
  );
}

class EDictationApp extends ConsumerWidget {
  const EDictationApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'e-dictation',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
