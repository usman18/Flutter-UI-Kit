import 'package:material_ui/material_ui.dart';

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
          style: TextStyle(
            fontSize: 26
          ),
        ),
        Row(
          children: <Widget>[
            Icon(icon,
              size: 15,
            ),
            SizedBox(width: 4,),
            Text(subTitle,
              style: TextStyle(
                fontSize: 12,
              ),
            )
          ],
        )
      ],
    );
  }
}

