import 'package:material_ui/material_ui.dart';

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
          borderRadius: BorderRadius.all(Radius.circular(10,))
        ),
        padding: EdgeInsets.all(8),
        child: Icon(icon, color: iconColor,),
      ),
    );
  }
}
