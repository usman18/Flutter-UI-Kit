import 'package:material_ui/material_ui.dart';
import 'package:food_ordering_app_ui/pages/liked_page.dart';
import 'package:food_ordering_app_ui/pages/menu_page.dart';
import 'package:food_ordering_app_ui/pages/previous_orders_page.dart';
import 'package:food_ordering_app_ui/pages/profile_page.dart';

import 'components/action_button.dart';
import 'styles.dart';

void main() => runApp(FoodOrderingApp());

class FoodOrderingApp extends StatelessWidget {
  const FoodOrderingApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food App',
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'PlusJakartaSans',
        primaryColor: Colors.white, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: AppColors.accent),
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
        bottom: false,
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
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(child: Text("Menu", style: AppText.screenTitle,)),
          ActionButton(icon: Icons.add_shopping_cart,),
        ],
      ),
    );
  }


  Widget _buildBottomBar() {
    return Container(
      color: AppColors.mint,
      child: ClipRRect(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(26), topRight: Radius.circular(26,),),
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          child: Row(
            children: _bottomBarIcons.map((icon) {
              int position = _bottomBarIcons.indexOf(icon);
              return Expanded(child:
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() {
                        _currentBottomTabSelected = position;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        _currentBottomTabSelected == position ? _getCircle() : Icon(_bottomBarIcons[position], color: AppColors.ink,),
                        if (position == _currentBottomTabSelected)
                          Flexible(
                            child: Text(_bottomBarLabels[position],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.navLabel,),
                          ),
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



