import 'package:chat_app/model/message.dart';

class Chat {

  String userName;
  late String profilePic;   //Set later, in ChatsScreen
  int unreadMessages;
  String timestamp;
  List<Message> messages;
  bool isActive;

  Chat({required this.userName, required this.unreadMessages, required this.timestamp, required this.messages, required this.isActive});


}