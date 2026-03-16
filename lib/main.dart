import 'package:all_wid/config/router/app_router.dart';
import 'package:all_wid/config/theme/app_theme.dart';
import 'package:all_wid/presentation/providers/theme_provider.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedColor = ref.watch(selectedColorProvider);
    final isDark = ref.watch(isDarkProvider);
    return MaterialApp(
      title: "All Widget",
      theme: AppTheme(isDark: isDark, selectedColor: selectedColor).getTheme(),
      initialRoute: "/",
      routes: AppRouter.routes,
    );
  }
}
