import 'package:material_ui/material_ui.dart';
import 'package:food_ordering_app_ui/pages/liked_page.dart';
import 'package:food_ordering_app_ui/pages/menu_page.dart';
import 'package:food_ordering_app_ui/pages/previous_orders_page.dart';
import 'package:food_ordering_app_ui/pages/profile_page.dart';

import 'components/action_button.dart';

void main() => runApp(FoodOrderingApp());

class FoodOrderingApp extends StatelessWidget {
  const FoodOrderingApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food App',
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: Colors.white, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color(0xff127A73)),
        // Flutter 1.x coloured a focused (light) TextField with primaryColor; keep that.
        inputDecorationTheme: InputDecorationThemeData(
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 2)),
          prefixIconColor: WidgetStateColor.resolveWith((states) => states.contains(WidgetState.focused) ? Colors.white : Colors.black45),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final List<Widget> _pages = [MenuPage(), LikedItemsPage(), PreviousOrdersPage(), ProfilePage()];

  final List<IconData> _bottomBarIcons = [Icons.home, Icons.favorite_border, Icons.calendar_today, Icons.person_outline,];
  final List<String> _bottomBarLabels = ["Menu", "Liked", "Orders", "Profile"];

  int _currentBottomTabSelected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            _buildAppBar(),
            Expanded(child: _pages[_currentBottomTabSelected]),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }


  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(child: Text("Menu", style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600, ),)),
          ActionButton(icon: Icons.add_shopping_cart,),
        ],
      ),
    );
  }


  Widget _buildBottomBar() {
    return Container(
      color: Color(0xffB9D7D5),
      child: ClipRRect(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(26), topRight: Radius.circular(26,),),
        child: Container(
          color: Colors.white,
          child: Row(
            children: _bottomBarIcons.map((icon) {
              int position = _bottomBarIcons.indexOf(icon);
              return Expanded(child:
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentBottomTabSelected = position;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        _currentBottomTabSelected == position ? _getCircle() : Icon(_bottomBarIcons[position]),
                        Visibility(
                          visible: position == _currentBottomTabSelected,
                          child: Text(_bottomBarLabels[position],
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Theme.of(context).colorScheme.secondary, fontSize: 12,),),
                        )
                      ],
                    ),
                  ),
                )
              );
            }).toList(),
          ),
        ),
      ),
    );
  }


  Widget _getCircle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        radius: 4,
      ),
    );
  }




}



