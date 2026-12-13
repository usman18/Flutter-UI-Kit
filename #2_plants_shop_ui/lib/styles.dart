import 'package:material_ui/material_ui.dart';

/// Shared colours, radii and text styles for the plant screen.
/// The font family itself (Outfit) is set once on the app's ThemeData.
class AppColors {
  static const Color background = Color(0xff0A2129);
  static const Color surface = Color(0xff11323B);
  static const Color sage = Color(0xff799271);
  static const Color mutedOnDark = Color(0xB3FFFFFF); // white, 70%
}

class AppRadius {
  static const double card = 16;
}

class AppText {
  static const TextStyle screenTitle = TextStyle(
    color: Colors.white,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
    height: 1.1,
  );

  static const TextStyle sectionHeader = TextStyle(
    color: Colors.white,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );

  static const TextStyle body = TextStyle(
    color: Colors.white,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static const TextStyle subtitle = TextStyle(
    color: AppColors.mutedOnDark,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  static const TextStyle chip = TextStyle(
    color: Colors.white,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  static const TextStyle sizeValue = TextStyle(
    color: Colors.white,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle cta = TextStyle(
    color: AppColors.background,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );

  static const TextStyle price = TextStyle(
    color: AppColors.sage,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
