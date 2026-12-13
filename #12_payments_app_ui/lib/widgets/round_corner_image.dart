import 'package:material_ui/material_ui.dart';

import '../constants.dart';


class RoundCornerImage extends StatelessWidget {
  final String imageUrl;

  const RoundCornerImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      child: Image.network(imageUrl,
        fit: BoxFit.cover,
        height: 60,
        width: 60,
        // HTML <img> on web, so hosts without CORS headers still render.
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
            frame == null && !wasSynchronouslyLoaded ? _placeholder(Icons.person_outline) : child,
        errorBuilder: (context, error, stackTrace) => _placeholder(Icons.person_outline),
      ),
    );
  }

  Widget _placeholder(IconData icon) {
    return Container(
      height: 60,
      width: 60,
      color: kPrimaryColor.withValues(alpha: 0.08),
      alignment: Alignment.center,
      child: Icon(icon, color: kPrimaryColor.withValues(alpha: 0.4)),
    );
  }
}
