import 'package:material_ui/material_ui.dart';
import 'package:github_ui/constants.dart';
import 'package:github_ui/ui/widgets/network_picture.dart';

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
                  // Column (not a vertical Wrap) so long lines ellipsize instead of being clipped.
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(issue,
                        style: kMetaTextStyle.copyWith(fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 6,),
                      Text(title,
                        style: kSectionTextStyle.copyWith(fontSize: 15, color: Colors.black87),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8,),
                      Row(
                        children: <Widget>[
                          ClipRRect(borderRadius: BorderRadius.all(Radius.circular(6)),child: NetworkPicture(profilePic,
                            height: 24,
                            width: 24,
                            iconSize: 14,
                          ),
                          ),
                          SizedBox(width: 8,),
                          Expanded(
                            child: Text(description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: kTextStyle.copyWith(
                                fontSize: 14,
                                color: Colors.grey.shade700
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Text(timestamp,
                style: kMetaTextStyle.copyWith(fontFeatures: kTabularFigures),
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
