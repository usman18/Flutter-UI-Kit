import 'package:material_ui/material_ui.dart';
import 'package:tour_info_app/text_styles.dart';

class Label extends StatelessWidget {
  final String title;
  final IconData icon;
  final String subTitle;

  const Label({super.key, required this.title, required this.icon, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(title,
          style: kStatValueStyle,
        ),
        SizedBox(height: 4,),
        Row(
          children: <Widget>[
            Icon(icon,
              size: 14,
              color: Colors.white70,
            ),
            SizedBox(width: 4,),
            Text(subTitle,
              style: kStatLabelStyle,
            )
          ],
        )
      ],
    );
  }
}
