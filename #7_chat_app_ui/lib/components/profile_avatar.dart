import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Circular network avatar. Uses CachedNetworkImage (an HTML <img> on web, so
/// it renders without CORS) with a soft tinted placeholder.
class ProfileAvatar extends StatelessWidget {
  final String url;
  final double radius;

  const ProfileAvatar({super.key, required this.url, required this.radius});

  @override
  Widget build(BuildContext context) {
    final double size = radius * 2;
    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (context, url) => _placeholder(size),
        errorWidget: (context, url, error) => _placeholder(size),
      ),
    );
  }

  Widget _placeholder(double size) {
    return Container(
      width: size,
      height: size,
      color: AppColors.placeholder,
      alignment: Alignment.center,
      child: Icon(Icons.person, size: size * 0.55, color: Colors.white.withValues(alpha: 0.3)),
    );
  }
}
