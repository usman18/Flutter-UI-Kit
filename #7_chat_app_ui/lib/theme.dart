import 'package:material_ui/material_ui.dart';

/// App-wide colours and text styles. The font family (Inter) is set once on
/// the ThemeData, so these styles only describe size, weight and spacing.
class AppColors {
  static const Color background = Color(0xff22232A);
  static const Color accent = Color(0xff2489FF);
  static const Color mutedText = Color(0xff9E9E9E);
  static const Color placeholder = Color(0xff2E3039);
}

class AppText {
  /// Large screen title ("Chats").
  static const TextStyle screenTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
    color: Colors.white,
  );

  /// Section headers ("Stories", "Messages").
  static const TextStyle section = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  /// Contact name in the list and in the chat app bar.
  static const TextStyle name = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );

  /// Chat bubble text.
  static const TextStyle message = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.4,
    letterSpacing: -0.1,
  );

  /// Secondary / meta text (last message preview, timestamps).
  static const TextStyle meta = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.mutedText,
  );

  static const TextStyle time = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.mutedText,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle badge = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: false,
    brightness: Brightness.dark,
    fontFamily: 'Inter',
    primaryColor: AppColors.background,
    colorScheme: ThemeData.dark(useMaterial3: false).colorScheme.copyWith(
      primary: AppColors.accent,
      secondary: AppColors.accent,
    ),
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.background),
  );
}
