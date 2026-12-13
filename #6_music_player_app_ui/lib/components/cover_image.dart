import 'package:material_ui/material_ui.dart';

/// Network artwork with rounded corners and a soft placeholder while it loads
/// or when it fails. Uses an HTML <img> on web so it renders without CORS.
class CoverImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;

  const CoverImage({super.key, required this.url, this.width, this.height, required this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        loadingBuilder: (context, child, progress) => progress == null ? child : _placeholder(),
        errorBuilder: (context, error, stackTrace) => _placeholder(),
      ),
    );
  }

  Widget _placeholder() {
    final double iconSize = ((height ?? 60) * 0.4).clamp(16, 56).toDouble();
    return Container(
      width: width,
      height: height,
      color: const Color(0xff484249),
      alignment: Alignment.center,
      child: Icon(Icons.music_note, size: iconSize, color: Colors.white.withValues(alpha: 0.4)),
    );
  }
}
