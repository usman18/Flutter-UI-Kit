import 'package:chat_app/model/chat.dart';
import 'package:chat_app/model/message.dart';
import 'package:material_ui/material_ui.dart';

import '../components/profile_avatar.dart';
import '../theme.dart';


class ChatScreen extends StatelessWidget {

  final Chat chat;

  const ChatScreen(this.chat, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: _buildAppBar(context),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (_, position){
        Message message = chat.messages[position % chat.messages.length];

        if (message.uid == "ME") {
          return _buildMyMessage(context, message.message);
        } else {
          return _buildReceivedMessage(context, message.message);
        }

      },
        itemCount: chat.messages.length,
        physics: BouncingScrollPhysics(),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16),
          child: Icon(Icons.phone,
            color: Theme.of(context).colorScheme.secondary,
          ),
        )
      ],
      title: Row(
        children: <Widget>[
          Stack(
            children: <Widget>[
              ProfileAvatar(
                url: chat.profilePic,
                radius: 20,
              ),
              Positioned(
                bottom: 2,
                right: 0,
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: chat.isActive ? Colors.green[700] : Colors.transparent,
                ),
              )
            ],
          ),
          SizedBox(width: 12,),
          Expanded(
            child: Text(chat.userName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.name.copyWith(fontSize: 17),
            ),
          ),

        ],
      ),
    );
  }


  Widget _buildMyMessage(BuildContext context, String msg) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.65,
          ),
          child: Text(msg,
            style: AppText.message,
          ),
        ),
      ],
    );
  }

  Widget _buildReceivedMessage(BuildContext context, String msg) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Expanded(child: Text("")),
        Container(
          decoration: BoxDecoration(
            color: Color(0xff535875),
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.65,
          ),
          child: Text(msg,
            style: AppText.message,
          ),
        ),
      ],
    );
  }
  
  
  
  Widget _buildBottomNavigationBar(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
      margin: EdgeInsets.only(left: 12, right: 12, bottom: 16, top: 12),
      padding: EdgeInsets.only(left: 16),
      decoration: BoxDecoration(
        color: Color(0xff313244),
        borderRadius: BorderRadiusDirectional.horizontal(start: Radius.circular(56), end: Radius.circular(56)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: TextField(
                style: AppText.message,
                cursorColor: AppColors.accent,
                decoration: InputDecoration(
                  hintText: 'Type your message',
                  hintStyle: AppText.message.copyWith(color: AppColors.mutedText),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.attach_file,
              color: Colors.grey,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(2.0),
            child: FloatingActionButton(onPressed: (){},
              elevation: 2,
              backgroundColor: Theme.of(context).colorScheme.secondary,
              child: Icon(Icons.send,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
  




}
