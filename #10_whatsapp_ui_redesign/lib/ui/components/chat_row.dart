import 'package:material_ui/material_ui.dart';
import 'package:whatsapp_ui_redesign/model/chat_model.dart';
import 'package:whatsapp_ui_redesign/ui/styles.dart';

class ChatRow extends StatelessWidget {
  final Chat chat;

  const ChatRow({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          _buildProfilePic(context),
          Visibility(
            visible: chat.unseenCount > 0,
            child: Positioned(
              top: 0,
              right: -2,
              child: _buildBadge(context, chat.unseenCount.toString()),
            ),
          ),
        ],
      ),
      title: Row(
        children: <Widget>[
          Expanded(
            child: Text(chat.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: kChatNameStyle,
            ),
          ),
          Visibility(
            visible: chat.unseenCount > 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: CircleAvatar(
                radius: 3,
                backgroundColor: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ),
        ],
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                chat.message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: kChatMessageStyle,
              ),
            ),
            SizedBox(width: 8,),
            Text(chat.timestamp,
              style: kMetaStyle,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilePic(BuildContext context) {

    String placeHolder = "https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse3.mm.bing.net%2Fth%3Fid%3DOIP._BF2jL6kA3q44G3Wa81SzAHaFG%26pid%3DApi&f=1";
    const double size = 40;

    // Soft tinted circle shown while the photo loads or if it fails.
    final Widget fallback = Container(
      width: size,
      height: size,
      color: Colors.blueGrey[50],
      alignment: Alignment.center,
      child: Icon(Icons.person_rounded,
        size: 24,
        color: Colors.blueGrey[200],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
      padding: EdgeInsets.all(2),
      child: ClipOval(
        child: Image.network(chat.profilePicUrl ?? placeHolder,
          width: size,
          height: size,
          fit: BoxFit.cover,
          webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
          loadingBuilder: (context, child, progress) => progress == null ? child : fallback,
          errorBuilder: (context, error, stackTrace) => fallback,
        ),
      ),
    );
  }

  Widget _buildBadge(BuildContext context, String count) {
    return Container(
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        radius: 8,
        child: Text(
          count,
          style: kCountStyle,
        ),
      ),
    );
  }
}
