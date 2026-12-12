import 'package:material_ui/material_ui.dart';





class TabWidget extends StatelessWidget {
  final String label;
  final int unreadCount;

  const TabWidget({super.key, required this.label, required this.unreadCount,});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(label,
        ),
        SizedBox(
          width: 8,
        ),
        Visibility(
          visible: unreadCount > 0,
          child: CircleAvatar(
            backgroundColor: Colors.blueGrey[300],
            radius: 10,
            child: Text(
              unreadCount.toString(),
              style: TextStyle(
                fontSize: 10,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

