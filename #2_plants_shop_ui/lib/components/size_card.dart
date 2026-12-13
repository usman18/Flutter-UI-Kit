import 'package:material_ui/material_ui.dart';

import '../styles.dart';

class SizeCard extends StatelessWidget {
  final String size;

  const SizeCard({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      margin: EdgeInsets.symmetric(horizontal: 8,),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.card)),
        color: AppColors.surface,
      ),
      child: Text(size, style: AppText.sizeValue),
    );
  }
}
