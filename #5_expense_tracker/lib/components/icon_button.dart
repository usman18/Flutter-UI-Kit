import 'package:material_ui/material_ui.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const ActionButton({super.key, required this.onTap, required this.icon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16,),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xff6F6D92).withValues(alpha: 0.45), width: 1),
          borderRadius: BorderRadius.all(Radius.circular(16)),
          color: Color(0xff1B192F),
        ),
        child: Icon(icon, color: Color(0xff6F5CF0), size: 20,),
      ),
    );
  }
}
