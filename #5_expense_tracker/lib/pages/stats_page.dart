import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0,),
      backgroundColor: Theme.of(context).primaryColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.insert_chart, size: 32, color: AppColors.inactiveIcon,),
            ),
            SizedBox(height: 16,),
            Text("Not constructed for brevity",
              style: AppText.body.copyWith(color: AppColors.mutedText),
            ),
          ],
        ),
      ),
    );
  }
}
