import 'package:material_ui/material_ui.dart';
import 'package:github_ui/providers/notification_provider.dart';
import 'package:github_ui/ui/profile_screen.dart';
import 'package:github_ui/ui/widgets/notification_widget.dart';
import 'package:github_ui/ui/widgets/network_picture.dart';

import '../constants.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        elevation: 0,
        title: Row(
          children: <Widget>[
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
              },
              child: ClipOval(
                child: NetworkPicture(kProfilePic, width: 30, height: 30, iconSize: 16),
              ),
            ),
            SizedBox(width: 16,),
            Text("Inbox", style: kTitleTextStyle,),
          ],
        ),
        actionsIconTheme: IconThemeData(
          color: kAccentColor,
        ),
        actions: <Widget>[
          IconButton(icon: Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Card(
      margin: EdgeInsets.zero,
      child: ListView.builder(itemBuilder: (_, position) {
        var notification = NotificationProvider.notifications[position];
        return NotificationWidget(
          title: notification.title,
          description: notification.description,
          issue: notification.issue,
          timestamp: notification.timestamp,
          profilePic: notification.userProfilePic,
          notificationType: notification.notificationType,
        );
      },
        itemCount: NotificationProvider.notifications.length,
        shrinkWrap: true,
      )
    );
  }
}




