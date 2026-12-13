import 'package:material_ui/material_ui.dart';

import '../styles.dart';

/// Friendly placeholder for tabs that are not built yet.
class EmptyState extends StatelessWidget {
  final IconData icon;

  const EmptyState({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.mint.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.accent, size: 32),
          ),
          SizedBox(height: 16),
          Text("Not constructed yet", style: AppText.cardTitle.copyWith(fontSize: 16)),
          SizedBox(height: 4),
          Text("This page is part of the design but has no UI yet.",
            textAlign: TextAlign.center,
            style: AppText.body.copyWith(fontSize: 13),
          ),
        ],
        ),
      ),
    );
  }
}
