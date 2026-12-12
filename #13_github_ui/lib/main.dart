import 'package:material_ui/material_ui.dart';
import 'package:github_ui/constants.dart';
import 'package:github_ui/ui/main_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: kPrimaryColor, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: kAccentColor),
        appBarTheme: AppBarTheme(backgroundColor: kPrimaryColor, foregroundColor: Colors.black87, iconTheme: IconThemeData(color: Colors.black)),
      ),
      home: MainScreen(),
    );

  }

}