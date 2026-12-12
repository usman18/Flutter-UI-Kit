import 'package:material_ui/material_ui.dart';

class TransparentButton extends StatelessWidget {
  final String text;
  final GestureTapCallback onTap;

  const TransparentButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(36), left: Radius.circular(36)),
        color: Colors.grey.withValues(alpha: 0.5)
        ),
        padding: EdgeInsets.all(16),
        child: Center(child: Text(text,
          style: TextStyle(
            fontSize: 18,
          ),
        )),
      ),
    );
  }
}

