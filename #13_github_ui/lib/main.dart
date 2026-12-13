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
        fontFamily: 'Inter',
        primaryColor: kPrimaryColor, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: kAccentColor),
        appBarTheme: AppBarTheme(backgroundColor: kPrimaryColor, foregroundColor: Colors.black87, iconTheme: IconThemeData(color: Colors.black)),
        dividerTheme: DividerThemeData(color: Colors.grey.shade200, thickness: 1),
        cardTheme: CardThemeData(elevation: 0.5, shadowColor: Colors.black26),
        textTheme: TextTheme(
          titleLarge: kTitleTextStyle,
          titleMedium: kSectionTextStyle,
          bodyLarge: kTextStyle,
          bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
          bodySmall: kMetaTextStyle,
        ),
      ),
      home: MainScreen(),
    );

  }

}