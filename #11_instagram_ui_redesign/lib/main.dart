import 'package:material_ui/material_ui.dart';
import 'package:instagram_ui_redesign/screens/home_screen.dart';

void main() => runApp(InstagramApp());

class InstagramApp extends StatelessWidget {
  const InstagramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: Colors.white, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color(0xffDB5867)),
        appBarTheme: AppBarTheme(backgroundColor: Colors.white, foregroundColor: Colors.black87, iconTheme: IconThemeData(color: Colors.black)),
      ),
      home: HomeScreen(),
    );
  }
}


