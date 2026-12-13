import 'package:appointment_app/constants.dart';
import 'package:material_ui/material_ui.dart';

/// Rounded network photo with a soft tinted placeholder while loading or on
/// error. Uses an HTML image element on web so it renders without CORS.
class PatientPhoto extends StatelessWidget {
  static const String defaultUrl =
      "https://www.thefamouspeople.com/profiles/images/edward-snowden-5.jpg";

  final double size;
  final double radius;
  final String url;

  const PatientPhoto({
    super.key,
    required this.size,
    this.radius = kCardRadius,
    this.url = defaultUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      child: Image.network(
        url,
        height: size,
        width: size,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : _placeholder(),
        errorBuilder: (context, error, stackTrace) => _placeholder(),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      height: size,
      width: size,
      color: kBlueColor.withValues(alpha: 0.08),
      alignment: Alignment.center,
      child: Icon(
        Icons.person_rounded,
        size: size * 0.5,
        color: kIndigoLight.withValues(alpha: 0.6),
      ),
    );
  }
}
