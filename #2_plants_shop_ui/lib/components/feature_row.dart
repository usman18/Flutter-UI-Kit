import 'package:material_ui/material_ui.dart';

import '../styles.dart';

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
          Icon(icon, color: AppColors.sage, size: 22,),
          SizedBox(width: 12,),
          Expanded(
            child: Text(feature,
              style: AppText.body,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
