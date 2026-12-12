import 'package:material_ui/material_ui.dart';

class NotificationWidget extends StatelessWidget {

  final int notificationType;
  final String issue;
  final String title;
  final String description;
  final String timestamp;
  final String profilePic;

  const NotificationWidget({super.key, required this.notificationType, required this.issue, required this.title, required this.description, required this.timestamp, required this.profilePic});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _getNotificationIcon(notificationType),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    direction: Axis.vertical,
                    spacing: 10,
                    children: <Widget>[
                      Text(issue,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 17,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.black,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        children: <Widget>[
                          ClipRRect(borderRadius: BorderRadius.all(Radius.circular(8)),child: Image.network(profilePic,
                            height: 24,
                            width: 24,
                          ),
                          ),
                          SizedBox(width: 12,),
                          Text(description, style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade700
                          ),)
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Text(timestamp,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade500
                ),
              ),
            ],
          ),
        ),
        Divider(
          height: 0,
        )
      ],
    );
  }


  Widget _getNotificationIcon(int notificationType) {
    switch (notificationType) {
      case 0:
        return Icon(Icons.info_outline, color: Colors.green,);
      case 1:
        return Icon(Icons.check_circle_outline, color: Colors.red.shade700,);
      case 2:
        return Icon(Icons.merge_type, color: Colors.deepPurple,);
    }
    return Icon(Icons.close);
  }


}
