import 'package:material_ui/material_ui.dart';

import '../styles.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const ActionButton({super.key, required this.icon, this.iconColor = Colors.white, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.button,)),
          boxShadow: AppShadows.soft,
        ),
        padding: EdgeInsets.all(10),
        child: Icon(icon, color: iconColor, size: 24,),
      ),
    );
  }
}
