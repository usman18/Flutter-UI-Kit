import 'package:material_ui/material_ui.dart';
import 'package:whatsapp_ui_redesign/ui/components/chat_row.dart';
import 'package:whatsapp_ui_redesign/ui/styles.dart';

import '../../chats_provider.dart';

class ChatsScreen extends StatelessWidget {
  final ChatsProvider _provider = ChatsProvider();

  ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: BouncingScrollPhysics(),
      // Bottom room so the last chat clears the docked FAB.
      padding: EdgeInsets.only(bottom: 40),
      children: <Widget>[
        SizedBox(height: 8,),
        _buildSearchField(),
        Column(
          children: _provider.chats.map((chat){
            return ChatRow(chat: chat);
          }).toList(),
        ),
      ],
    );
  }


  Widget _buildSearchField() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4),
      margin: EdgeInsets.fromLTRB(16, 8, 16, 8),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: Colors.blueGrey[50],
        borderRadius: BorderRadius.all(Radius.circular(12),),
      ),
      child: TextField(
        style: kChatNameStyle.copyWith(fontSize: 15, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search,
            size: 20,
          ),
          labelText: "Search",
          labelStyle: kChatMessageStyle,
          floatingLabelBehavior: FloatingLabelBehavior.never,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

}
