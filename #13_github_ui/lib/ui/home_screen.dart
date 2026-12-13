import 'package:material_ui/material_ui.dart';
import 'package:github_ui/ui/profile_screen.dart';
import 'package:github_ui/ui/widgets/network_picture.dart';

import '../constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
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
            Text("Home", style: kTitleTextStyle,),
          ],
        ),
        actionsIconTheme: IconThemeData(
          color: kAccentColor,
        ),
        actions: <Widget>[
          IconButton(icon: Icon(Icons.add_circle_outline), onPressed: () {}),
        ],
      ),
      body: _buildBody(),
    );
  }



  Widget _buildBody() {

    Widget buildLabel(String label, IconData icon, Color color) {
      return ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          child: Container(
            height: 32,
            width: 32,
            color: color,
            child: Icon(icon, size: 20 , color: Colors.white,),
          ),
        ),
        title: Text(label,
          style: kTextStyle,
        ),
      );
    }


    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text("My Work", style: kSectionTextStyle,),
          ),
          SizedBox(height: 8,),
          buildLabel("Issues", Icons.warning, Colors.green.shade500),
          buildLabel("Pull Requests", Icons.call_merge, Colors.indigoAccent),
          buildLabel("Repositories", Icons.book, Colors.purple),
          buildLabel("Organizations", Icons.people, Colors.deepOrange),
          SizedBox(height: 8,),
        ],
      ),
    );

  }



}
