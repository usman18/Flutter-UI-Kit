import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

/// A Pokémon artwork with a soft placeholder while loading or on error.
///
/// On mobile it uses CachedNetworkImage. On web it uses an HTML <img>
/// element, because the image host sends no CORS headers and the web
/// fetch-based loaders can't display it.
class PokemonImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  /// Colour of the placeholder icon (pick one that reads on the background).
  final Color placeholderColor;

  const PokemonImage(this.url, {super.key, this.width, this.height, this.fit = BoxFit.contain, this.placeholderColor = Colors.black26});

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
            frame == null && !wasSynchronouslyLoaded ? _placeholder(Icons.catching_pokemon) : child,
        errorBuilder: (context, error, stackTrace) => _placeholder(Icons.image_not_supported_outlined),
      );
    }
    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => _placeholder(Icons.catching_pokemon),
      errorWidget: (context, url, error) => _placeholder(Icons.image_not_supported_outlined),
    );
  }

  Widget _placeholder(IconData icon) {
    return SizedBox(
      width: width,
      height: height,
      child: Center(child: Icon(icon, size: 40, color: placeholderColor)),
    );
  }
}
