import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class RoundCornerButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const RoundCornerButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Material + InkWell share the pill shape so the ripple stays inside it.
    return Material(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.all(Radius.circular(kCornerRadius)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.all(Radius.circular(kCornerRadius)),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Text(text,
            style: kLabelTextStyle.copyWith(
              color: Colors.grey.shade700,
            ),
          ),
        ),
      ),
    );
  }
}
