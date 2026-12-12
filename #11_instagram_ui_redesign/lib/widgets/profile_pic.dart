import 'package:material_ui/material_ui.dart';

class ProfilePic extends StatelessWidget {
  final String profilePic;
  final double radius;

  const ProfilePic({super.key, required this.profilePic, required this.radius});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).colorScheme.secondary),
      ),
      child: CircleAvatar(
        backgroundImage: NetworkImage(profilePic),
        radius: radius,
      ),
    );
  }
}
