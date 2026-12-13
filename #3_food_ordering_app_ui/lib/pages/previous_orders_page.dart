import 'package:material_ui/material_ui.dart';
import 'package:food_ordering_app_ui/components/empty_state.dart';

class PreviousOrdersPage extends StatelessWidget {
  const PreviousOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(icon: Icons.calendar_today);
  }
}
