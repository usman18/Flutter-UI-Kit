import 'package:material_ui/material_ui.dart';

/// Image.network with a soft tinted placeholder while loading or on error.
///
/// Uses an HTML <img> element on web so images from hosts without CORS
/// headers still render in the web demo.
class NetworkPicture extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double iconSize;

  /// Shape of the placeholder when no height is given (e.g. a feed
  /// image whose real size is only known once it has loaded).
  final double placeholderAspectRatio;

  const NetworkPicture(this.url, {super.key, this.width, this.height, this.fit = BoxFit.cover, this.iconSize = 24, this.placeholderAspectRatio = 1});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
      // Placeholder until the first frame arrives (also works for HTML-element
      // images on web, which report no loading progress).
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
          frame == null && !wasSynchronouslyLoaded ? _placeholder(Icons.image_outlined) : child,
      errorBuilder: (context, error, stackTrace) => _placeholder(Icons.broken_image_outlined),
    );
  }

  Widget _placeholder(IconData icon) {
    final box = Container(
      width: width,
      height: height,
      color: Colors.grey.shade100,
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: Colors.grey.shade400),
    );
    if (height != null) return box;
    return AspectRatio(aspectRatio: placeholderAspectRatio, child: box);
  }
}
