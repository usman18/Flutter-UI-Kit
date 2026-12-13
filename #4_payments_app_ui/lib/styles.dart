import 'package:material_ui/material_ui.dart';

/// Shared colours and text styles. The font family itself (Manrope) is set
/// once on the app's ThemeData.
class AppColors {
  static const Color surface = Color(0xff3A3A3A);
  // Muted labels: lighter than the original grey[600] so they stay readable
  // on the dark surface.
  static const Color label = Color(0xffA8A8A8);
  static const Color cardLabel = Color(0xD9FFFFFF); // white, 85%
}

class AppText {
  static const TextStyle screenTitle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
  );

  static const TextStyle overline = TextStyle(
    color: AppColors.label,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.8,
  );

  static const TextStyle cardOverline = TextStyle(
    color: AppColors.cardLabel,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.8,
  );

  static const TextStyle currency = TextStyle(
    color: Colors.white,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle balance = TextStyle(
    color: Colors.white,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
    height: 1.1,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle cardNumber = TextStyle(
    color: Colors.white,
    fontSize: 17,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.8,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle initials = TextStyle(
    color: Colors.white,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.3,
  );

  static const TextStyle contactName = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle listTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle listMeta = TextStyle(
    color: AppColors.label,
    fontSize: 13,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle amount = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
