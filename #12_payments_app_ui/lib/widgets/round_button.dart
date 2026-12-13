import 'package:material_ui/material_ui.dart';

class RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const RoundButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: Colors.black87,
        padding: EdgeInsets.symmetric(horizontal: 16),
        minimumSize: Size(88, 36),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(2))),
      ),
      child: CircleAvatar(
        backgroundColor: Colors.grey.shade300,
        foregroundColor: Colors.grey.shade700,
        child: Icon(icon),
      ),
    );
  }
}
