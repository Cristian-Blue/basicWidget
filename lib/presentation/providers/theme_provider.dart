import 'package:all_wid/config/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final colorListProvider = Provider((res) => colorList);

final selectedColorProvider = StateProvider((ref) => 0);

final isDarkProvider = StateProvider((ref) => false);

// class ThemeProvider extends StateNotifier<AppTheme> {}
