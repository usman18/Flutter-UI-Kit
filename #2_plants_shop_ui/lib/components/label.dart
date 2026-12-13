import 'package:material_ui/material_ui.dart';

import '../styles.dart';

class Label extends StatelessWidget {
  final String label;
  final Color color;


  const Label({super.key, required this.label, this.color = Colors.amber});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Text(label,
        style: AppText.chip,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
