import 'package:material_ui/material_ui.dart';

class InstagramFab extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const InstagramFab({super.key, required this.icon, required this.onTap});


  @override
  Widget build(BuildContext context) {
    // Same 4px outer margin the old Card had, so it still sits in the notch.
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Container(
        height: 56,
        width: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // Soft shadow tinted with the gradient instead of a grey elevation.
          boxShadow: [
            BoxShadow(color: Color(0xffC45471).withValues(alpha: 0.35), blurRadius: 16, offset: Offset(0, 6)),
          ],
          gradient: LinearGradient(
            colors: [Color(0xffC45471), Color(0xffE77854),],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: IconButton(icon: Icon(icon,
          size: 30,
          color: Colors.white,
        ), onPressed: onTap,)
      ),
    );
  }
}
