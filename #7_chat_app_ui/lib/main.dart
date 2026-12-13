import 'package:chat_app/pages/chats_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'theme.dart';

void main() => runApp(ChatApp());

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildAppTheme(),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: ChatsScreen(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: FloatingActionButton(onPressed: (){},
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: Icon(Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 16),
      color: Color(0xff313340),
      child: SafeArea(
        top: false,
        child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Icon(Icons.comment,),
          Icon(Icons.people_outline,
            color: Colors.grey,
          ),
          Icon(Icons.settings,
            color: Colors.grey,
          ),
        ],
      ),
      ),
    );
  }


}




