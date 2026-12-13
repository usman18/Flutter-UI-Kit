import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Not constructed for brevity",
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
      ),
    );
  }
}
