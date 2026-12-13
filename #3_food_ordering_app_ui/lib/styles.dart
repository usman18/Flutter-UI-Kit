import 'package:material_ui/material_ui.dart';

/// Shared colours, radii and text styles. The font family itself
/// (Plus Jakarta Sans) is set once on the app's ThemeData.
class AppColors {
  static const Color accent = Color(0xff127A73);
  static const Color mint = Color(0xffB9D7D5);
  static const Color ink = Color(0xff1D1F1F);
  static const Color inkMuted = Color(0xff6B7272);
  static const Color time = Color(0xff2E9E4F);
  static const Color rating = Color(0xffE0483C);
}

class AppRadius {
  static const double card = 20;
  static const double button = 12;
}

class AppShadows {
  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 6)),
  ];
}

class AppText {
  static const TextStyle screenTitle = TextStyle(
    color: AppColors.ink,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
    height: 1.15,
  );

  static const TextStyle itemTitle = TextStyle(
    color: AppColors.ink,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  static const TextStyle cardTitle = TextStyle(
    color: AppColors.ink,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );

  static const TextStyle body = TextStyle(
    color: AppColors.inkMuted,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  static const TextStyle meta = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle priceSmall = TextStyle(
    color: AppColors.ink,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle priceLarge = TextStyle(
    color: AppColors.ink,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle button = TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  static const TextStyle navLabel = TextStyle(
    color: AppColors.accent,
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );
}

/// Soft tinted box shown while a food photo loads or when it fails.
class ImagePlaceholder extends StatelessWidget {
  final bool loading;

  const ImagePlaceholder({super.key, this.loading = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffE6F0EF),
      alignment: Alignment.center,
      child: loading
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.accent),
            )
          : Icon(Icons.restaurant, color: AppColors.accent.withValues(alpha: 0.5), size: 32),
    );
  }
}

/// Network food photo that also renders on Flutter web without CORS.
class FoodImage extends StatelessWidget {
  final String url;

  const FoodImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : ImagePlaceholder(loading: true),
      errorBuilder: (context, error, stackTrace) => ImagePlaceholder(),
    );
  }
}
