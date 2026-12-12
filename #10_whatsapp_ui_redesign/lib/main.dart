import 'package:material_ui/material_ui.dart';
import 'package:whatsapp_ui_redesign/ui/pages/home_screen.dart';

void main() => runApp(WhatsappUI());

class WhatsappUI extends StatelessWidget {
  const WhatsappUI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: Colors.white, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.greenAccent.shade700),
        appBarTheme: AppBarTheme(backgroundColor: Colors.white, foregroundColor: Colors.black87),
      ),
      initialRoute: '/',
      routes: {
        '/' : (_) => HomeScreen(),
      },
    );
  }
}
