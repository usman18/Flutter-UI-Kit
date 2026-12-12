import 'package:material_ui/material_ui.dart';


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
      ),
    );
  }
}
