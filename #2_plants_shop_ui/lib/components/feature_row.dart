import 'package:material_ui/material_ui.dart';

class FeatureRow extends StatelessWidget {
  final String feature;
  final IconData icon;

  const FeatureRow({super.key, required this.feature, required this.icon});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: Color(0xff799271),),
          SizedBox(width: 8,),
          Text(feature, style: TextStyle(color: Colors.white, fontSize: 14,),),
        ],
      ),
    );
  }
}
