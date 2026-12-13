import 'package:material_ui/material_ui.dart';
import 'package:tour_info_app/text_styles.dart';

class TransparentButton extends StatelessWidget {
  final String text;
  final GestureTapCallback onTap;

  const TransparentButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.grey.withValues(alpha: 0.45),
      shape: StadiumBorder(
        side: BorderSide(color: Colors.white.withValues(alpha: 0.18)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Center(child: Text(text,
            style: kButtonStyle,
          )),
        ),
      ),
    );
  }
}
