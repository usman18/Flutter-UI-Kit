import 'package:material_ui/material_ui.dart';

/// App-wide colours and text styles. The font family (Sora) is set once on
/// the ThemeData, so these styles only describe size, weight and spacing.
class AppColors {
  static const Color background = Color(0xff1C1934);
  static const Color surface = Color(0xff2D294A);
  static const Color mutedText = Color(0xff8B88A6);
  static const Color accentText = Color(0xff8E7DF0);
  static const Color inactiveIcon = Color(0xff757495);
}

class AppText {
  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  /// Large screen title ("This week").
  static const TextStyle display = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
    height: 1.2,
  );

  /// Hero amount ("$4.12").
  static const TextStyle amountHero = TextStyle(
    fontSize: 44,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.2,
    height: 1.1,
    fontFeatures: _tabular,
  );

  /// Stepper amount ("$10.00").
  static const TextStyle amount = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    fontFeatures: _tabular,
  );

  /// Section headers ("Recurring contribution", "How can we help you?").
  static const TextStyle section = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );

  static const TextStyle body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  /// Secondary / meta text.
  static const TextStyle meta = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
}

ThemeData buildAppTheme() {
  final ColorScheme scheme =
      ThemeData.dark(useMaterial3: false).colorScheme.copyWith(secondary: Colors.pink);
  return ThemeData(
    useMaterial3: false,
    brightness: Brightness.dark,
    fontFamily: 'Sora',
    primaryColor: AppColors.background,
    colorScheme: scheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      titleTextStyle: TextStyle(
        fontFamily: 'Sora',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: Colors.white,
      ),
    ),
  );
}
