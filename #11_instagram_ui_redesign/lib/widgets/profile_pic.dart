import 'package:material_ui/material_ui.dart';
import 'package:instagram_ui_redesign/widgets/network_picture.dart';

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
        border: Border.all(color: Theme.of(context).colorScheme.secondary, width: 1.5),
      ),
      child: ClipOval(
        child: NetworkPicture(
          profilePic,
          width: radius * 2,
          height: radius * 2,
          iconSize: radius * 0.8,
        ),
      ),
    );
  }
}
