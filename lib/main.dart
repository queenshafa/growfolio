import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'features/shell/main_shell.dart';
import 'providers/growfolio_providers.dart';

void main() {
  runApp(const ProviderScope(child: GrowfolioApp()));
}

class GrowfolioApp extends ConsumerWidget {
  const GrowfolioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(growfolioProvider.select((s) => s.themeMode));

    return MaterialApp(
      title: 'Growfolio',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: const MainShell(),
    );
  }
}
