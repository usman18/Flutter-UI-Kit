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
        fontFamily: 'PlusJakartaSans',
        primaryColor: Colors.white, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color(0xffDB5867)),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          iconTheme: IconThemeData(color: Colors.black),
          // A hairline shadow instead of the heavy default elevation.
          elevation: 1,
          shadowColor: Colors.black26,
        ),
        dividerTheme: DividerThemeData(color: Colors.grey.shade200, thickness: 1),
        // One type scale for the whole app: bold titles and numbers,
        // SemiBold names, Regular body, smaller muted meta text.
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -0.3),
          titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: -0.2),
          titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, height: 1.4),
          bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade600),
          labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 1.0),
        ),
      ),
      home: HomeScreen(),
    );
  }
}


