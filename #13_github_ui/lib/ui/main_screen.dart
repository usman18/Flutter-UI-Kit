import 'package:material_ui/material_ui.dart';
import 'package:github_ui/ui/notifications_screen.dart';
import 'package:github_ui/ui/search_screen.dart';

import '../constants.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentPage = 0;

  List<Widget> pages = [
    HomeScreen(),
    NotificationsScreen(),
    SearchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _buildBottomNavigationBar(),
      body: pages[currentPage],
    );
  }


  Widget _buildBottomNavigationBar() {

    return BottomNavigationBar(
      selectedItemColor: kAccentColor,
      unselectedItemColor: Colors.grey.shade600,
      selectedFontSize: 12,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
      items: [
      BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.grey.shade600,), label: "Home",
      activeIcon: Icon(Icons.home, color: kAccentColor,)
      ),
      BottomNavigationBarItem(icon: Icon(Icons.notifications_none, color: Colors.grey.shade600,), label: "Notifications",
      activeIcon: Icon(Icons.notifications, color: kAccentColor,)
      ),
      BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.grey.shade600,), label: "Search",
      activeIcon: Icon(Icons.search, color: kAccentColor,),
      ),
    ],
      currentIndex: currentPage,
      onTap: (int newSelected) {
        setState(() {
          currentPage = newSelected;
        });
      },
    );

  }

}

